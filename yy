def hitung_keaktifan(daftar_pertemuan): 
    hadir = {}
    
    for pertemuan in daftar_pertemuan:
        for nama in set(pertemuan):
            hadir[nama] = hadir.get(nama, 0) + 1
            
    kelompok = {}
    for nama, jumlah in hadir.items():
        if jumlah not in kelompok:
            kelompok[jumlah] = []
        kelompok[jumlah].append(nama)
        
    for jumlah in sorted(kelompok):
        print(f"Murid yang ikut {jumlah} pertemuan: {sorted(kelompok[jumlah])}")
    

daftar_pertemuan = eval(input()) # list dalam list
hitung_keaktifan(daftar_pertemuan)
