using BusinessObjects;

namespace Repositories
{
    public interface ICosmeticInformationRepository
    {
        Task<List<CosmeticInformation>> GetAllCosmetics();
        Task<CosmeticInformation?> GetOne(int id);
        Task<CosmeticInformation> Add(CosmeticInformation cosmeticInformation);
        Task<CosmeticInformation> Update(CosmeticInformation cosmeticInformation);
        Task<CosmeticInformation> Delete(int id);
        Task<List<CosmeticCategory>> GetAllCategories();
    }
}
