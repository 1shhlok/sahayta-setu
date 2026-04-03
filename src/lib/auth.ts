const ADMIN_CREDENTIALS = { username: 'admin', password: 'sahayta2024' };

export const loginAdmin = (username: string, password: string): boolean => {
  if (username === ADMIN_CREDENTIALS.username && password === ADMIN_CREDENTIALS.password) {
    localStorage.setItem('sahayta_admin', 'true');
    return true;
  }
  return false;
};

export const isAdminLoggedIn = (): boolean => localStorage.getItem('sahayta_admin') === 'true';

export const logoutAdmin = () => localStorage.removeItem('sahayta_admin');
