import React, { useState, useEffect } from 'react';
import axios from 'axios';
import { useNavigate } from 'react-router-dom';

const Home = () => {
  const [crimes, setCrimes] = useState([]);
  const [selectedCrime, setSelectedCrime] = useState('');
  const [error, setError] = useState(null);
  const navigate = useNavigate();

  useEffect(() => {
    axios.get('/api/crimes')
      .then(response => {
        console.log('Crimes received:', response.data);
        setCrimes(response.data.crimes || []);
        setError(null);
      })
      .catch(error => {
        console.error('Error fetching crimes:', error);
        setError('Erreur lors du chargement des types de crimes. Vérifiez que le serveur est en cours d\'exécution.');
      });
  }, []);

  const handleSubmit = (e) => {
    e.preventDefault();
    if (selectedCrime) {
      navigate(`/results?crime=${selectedCrime}`);
    } else {
      setError('Veuillez sélectionner un type de crime.');
    }
  };

  return (
    <div className="container">
      <div className="hero-section">
        <h1 className="hero-title">🔎 Système Expert d'Enquête Policière</h1>
        <p className="hero-subtitle">Analysez les preuves et déterminez la culpabilité des suspects</p>
      </div>
      <div className="form-card">
        <h2 className="form-title">Sélectionner un Crime</h2>
        {error && <p className="error-message">{error}</p>}
        <form onSubmit={handleSubmit} className="crime-form">
          <div className="form-group">
            <label htmlFor="crime" className="form-label">Type de crime :</label>
            <select
              name="crime"
              className="form-select"
              value={selectedCrime}
              onChange={(e) => setSelectedCrime(e.target.value)}
            >
              <option value="">Sélectionnez...</option>
              {crimes.length > 0 ? (
                crimes.map((crime, index) => (
                  <option key={index} value={crime}>{crime}</option>
                ))
              ) : (
                <option value="" disabled>Aucun crime disponible</option>
              )}
            </select>
          </div>
          <button type="submit" className="btn-primary">
            <span className="btn-icon">⚖️</span>
            <span>Analyser l'Enquête</span>
          </button>
        </form>
      </div>
    </div>
  );
};

export default Home;