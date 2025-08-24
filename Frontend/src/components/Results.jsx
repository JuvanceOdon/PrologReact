import React, { useState, useEffect } from 'react';
import axios from 'axios';
import { useSearchParams, useNavigate } from 'react-router-dom';

const Results = () => {
  const [searchParams] = useSearchParams();
  const [results, setResults] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const crime = searchParams.get('crime');
  const navigate = useNavigate();

  useEffect(() => {
    if (crime) {
      setLoading(true);
      axios.get(`/api/decision?crime=${crime}`)
        .then(response => {
          console.log('Results received:', response.data);
          setResults(response.data.results || []);
          setError(null);
          setLoading(false);
        })
        .catch(error => {
          console.error('Error fetching results:', error);
          setError('Erreur lors du chargement des résultats. Vérifiez que le serveur est en cours d\'exécution.');
          setLoading(false);
        });
    } else {
      setError('Aucun crime sélectionné.');
      setLoading(false);
    }
  }, [crime]);

  const getGenderIcon = (gender) => {
    return gender === 'male' ? '👨' : '👩';
  };

  return (
    <div className="container">
      <div className="result-header">
        <h1 className="result-title">📝 Résultat pour : <span className="crime-type">{crime || 'N/A'}</span></h1>
        <div className="back-nav">
          <button onClick={() => navigate('/')} className="btn-secondary">
            <span className="btn-icon">↩️</span>
            <span>Nouvelle Enquête</span>
          </button>
        </div>
      </div>
      {loading && <p className="loading-message">Chargement des résultats...</p>}
      {error && <p className="error-message">{error}</p>}
      {!loading && !error && results.length === 0 && (
        <p className="no-results">Aucun résultat disponible pour ce crime.</p>
      )}
      <div className="results-grid">
        {results.map((result, index) => (
          <div key={index} className="suspect-card">
            <div className="card-header">
              <h3 className="suspect-name">{getGenderIcon(result.gender)} {result.suspect}</h3>
              <div className={result.verdict === 'Coupable' ? 'guilty' : 'innocent'}>
                <span className="verdict-badge">{result.verdict}</span>
              </div>
            </div>
            <div className="card-body">
              <h4 className="evidence-title">🔎 Preuves analysées :</h4>
              <ul className="evidence-list">
                {result.path.map((evidence, idx) => (
                  <li key={idx} className="evidence-item">
                    <span className="evidence-bullet">▶</span>
                    <span className="evidence-text">{evidence}</span>
                  </li>
                ))}
              </ul>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
};

export default Results;