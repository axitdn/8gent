import appConfig from '../../src/config/appConfig';

export const app = {
  getPath: jest.fn().mockReturnValue(`/Users/ironben/Library/Application Support/${appConfig.name}`),
  quit: jest.fn(),
};
