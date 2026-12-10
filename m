Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901022;
	b=w0MRVm41ZdRqfNWn7in1dlkz70tJeCsEOkoF7M3CLZ7Tz0g9qPOnl7HsH1xhDwlhGZ1s
	 yGmg2QuXvdXlDXYMtHO0M7MhgOVHQcC1D0jXr+mmNYUFYZSzSX46W2CQsaJp4Eplr8URW
	 Gn7FsAboymrNhyHEtwAYtEdzQYrZggv+WnFDPHM/eBMydO+3fHwtIRxJBTSldAJCQC2Rj
	 rFGVc6oiUGhrWi6Tm1vPzpKg6uzlAkh3NO0AdXyO06m3Y17Zf1lfGP+X7tnaDGDf8uXEH
	 oy0aP0fgA3y2SASokLTbnQ58vyMICFxYO/FxFhfKNp2f/mLNpcvBZo1bcell0MIZ/LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901022;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=skhwC36CJQ4KiTG7XBbnHwijNPHeKsXIOGd4HZ8G4As=;
	b=p3xbalomGUBk+Cg65fVTeGRL8qc4UTa3WVJBsu4m4sA+3TburkkoTppJ0Kbsl/2y27YY
	 5xsNxeWZ4Homk4vEthYZTru70rH0wYnouzctI+wkO4KKLVdkD3RrIw//NRNzEmD+qXVUh
	 bmGnAVIcWLUj8P/okRmpb6wufrunYWyY84KJxg/Wgx/q6YbsMYMt/KGaoW/gTr9stq6T6
	 8ABHO7bE/Blyy2A9T2t4rpZodDXZBSFgsfnghUf0XtqjQRMHgoXkSwSxe74LPMX9W68ox
	 pWVbdw6A+kdPtcCReZmrIKxa7aD2nkW12C1Yxzk7z9NnJFMwsNssbgzNm/22o2LfGfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OaJSifUf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dln8ySJ8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C81C606A31A
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C81C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OaJSifUf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dln8ySJ8
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAA6g852398154
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:10:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=skhwC36CJQ4KiTG7XBbnHw
	ijNPHeKsXIOGd4HZ8G4As=; b=OaJSifUfeSky+Qz9bvJKJWp+jFLGm2QkDbz9WO
	oEFxd7kASO8lQzeMFFw1dBPBsyz5Az3ViP5AH4ZubxZ2kgobcLkkNOQPM6mU3O1v
	o4hEKg96jZyjq+S4iV6VWYbcRpmCUXnj276bvoOnV3LTrcWP1QKorNyKi8PjXNeM
	2R7deGe4P8ujVI9GezniEMWzdF83awbROErgqfA/PVvGWrTo/VINaEirLLKquUos
	lcDVcjeEVkCYiaq89yrbdgYEA1qNc7nGAioQADscynM1YNCQ4XvuRwFQo897J93I
	Xwz0DVXNWRiCYMtgFXsWgCQUl5rM5AZ1x+yS3Jc+uffZEklQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n9d1m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:10:21 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-998a2b06e4eso89559241.3
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 03:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901020; x=1797505820; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=skhwC36CJQ4KiTG7XBbnHwijNPHeKsXIOGd4HZ8G4As=;
        b=dln8ySJ8lerZIUCb9a6tKUrzrRqO1d2GNjaFBoP8DFeNU/EXcn2LONzkr6XOtErrrz
         u1JqvNFhfzXKDCmlQuB10yixd8naLEGJKZ4ZzTkAc6KDcv7gvxSevax3LxTUOKb09+WV
         IgKsseQxFqcUUwfaJ18Y7dBRJ36EmbaNz8KVzNMHvIRrCx0Am4KBZTSxB5mT3jXS+DmV
         cHKNdT9CO1D2OCRCu3yxuKyZf/Vjpj/QXXi9XAyWBa1deyw+FaEmxQu9b2Zat9UDnDlH
         4XweYj3amV7q9KE2sYXKLfsQsON4bxgqQ8iTdLnNNoYRdREW9owubsJ2LtUt/1PZawCr
         JVyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901020; x=1797505820;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=skhwC36CJQ4KiTG7XBbnHwijNPHeKsXIOGd4HZ8G4As=;
        b=0AAMo6LhXu9B3vMIy7OZ7HCUQqJPq+7aXMv4YWwKhAuSosWqyFnYtiZSqW6dm7Ccr9
         IZ+dyc4X3qad755OveirSBk4AFVJpCpRFNu1AsgnSOIxIjqj7bFCenSzzqIj90/GgfqI
         QPVfR5NrFCWEI9STZQIQy/THCfFZAsHf48NdKW/wnHZG0TJ3Jy1btdEXjhR3EhGKCd2N
         gz+KQi+33jaxJm6d3+Otsmibj5M8nSnbSECpGva1Htgtfvv87OuUbXp8fzOlmgrvwAq3
         vIDsOP5148d43qHDsXLjq6FS98/a94iwXtM3MKCCIig2REMVF/EbILE7TLMZi6BfW0ND
         uyCQ==
X-Forwarded-Encrypted: i=1; AL+hErEeaHffUEE5TPu9ESM6bRUmea+LQ9ifGsFJYYthmtRY/IUPSnS5Wf4mZfI+iB+eqmZafxrAEqyiDw6Y2w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHWXoollmQxp4j0yUK8YyMeF+tSFQ8ouMFYcZrPky+MrMd9pJf6
	4DuWByYK8rgygrNLWdgOLwdrn7D0jPa0CDL6XMdrQeORNgAz9kP5Zqeq0e/n/DIDd8LTzpjKHq+
	vMY3bbLqv88u6RKfQZSmpLImNNYjrAytFumuW66xzQG194c0E6a2eNa6dhg7rhwgE0g==
X-Gm-Gg: AZFdTZcb7PWt1wllwKUoZi2ExNeLhhaizXzItpjUva7SuMX4D37TW3JIejvvBuriR8M
	J50yIP1DjKt8CuVSeum5hZHKQxFal9R4p4EbdRWAls+erxYJ/QeTr2lIGqIIpQIIz1WJBxxZuYY
	JP4sGlFFyKuovtNy2IVVQjcBOt2epHjIWkJiP+fAXnW+fKyj6aWmIMyGFhPFiayAcQaEz3i5wvA
	YNJ8guqryJ4M3E0+Ox09DPgeB6QGAtkN25zgD6iRko6RiB3BinJORXL0eZxppVlbAMQ0SUEPiiF
	vI5eKb1BPyJvYvUDUxLUaJkvo3M+KY5HuICRYq86rcVxoAQjhvWvBcX3HkSuI31W3rNUhvF96bc
	fOMsfMO4mxr7G9MXFym0nQCA+IlRP3PrZgSBYzf7CcoVR9by1n8pTihVVM5nYBHM=
X-Received: by 2002:a05:6102:688c:b0:7db:1501:fac3 with SMTP id ada2fe7eead31-7db48f21fcbmr2562991137.27.1796901019990;
        Thu, 10 Dec 2026 03:10:19 -0800 (PST)
X-Received: by 2002:a05:6102:688c:b0:7db:1501:fac3 with SMTP id ada2fe7eead31-7db48f21fcbmr2562970137.27.1796901019488;
        Thu, 10 Dec 2026 03:10:19 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671715sm11397219f8f.27.2026.12.10.03.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:10:18 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net-next v2 0/2] net: stmmac: preliminary RXC gating fixes
Date: Thu, 10 Dec 2026 12:10:01 +0100
Message-Id: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNQQ6DIBBA0auQWTsGqaJ11Xs0LnCKlVTAAjU0x
 rs38QJd/+T9HaIORkfo2Q5BbyYa76BnomBAs3JPjeYBPQPBhawEbzEmaxVhyIS0eHrhZDKuHGm
 SDfHxIttOQsFgDXoy+ZTv4HRCp3OCoWAwm5h8+J7LrTr7X32rkONV6aauu6at+HjzMZbvj1rIW
 1uStzAcx/EDs8aws88AAAA=
X-Change-ID: 20261207-stmmac-rxc-clock-fix-p0-cf65c0b36786
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfXwSrFcP72oAXO
 ehZlvCzykrWZizGlZct0oZl6FedlDu5U7hH5tzJQiu5vhXSlnPT2nFk77VbuyvSbRvuoawHhCF7
 NjeQdxD3/k4ut+HWZoYT90Bgnesl4UJuDz1GbudzzfNMPv52GW1KkOY62apGdrvCJmJCyrB0kAY
 a49BldX4JS0kGFxeOMAQeKZ5vfJ9WnFGaCyWGX6La9OK+EvqxdLBFz50I4jW0itx05xssccjS56
 4V0SX9PJjyMV2vO4RDQASKUbyS3TT1FLSSCetwtRE8zh/SV51w9dKv7ujBz/fh5ceHkSsdo+QKi
 Dj12l1pymn0R2diAuUHWsVtNh87ay65qSb1PHdpDPtOpkjDRjtuk4ld9cKxNTFEg0dnixZ1ET7+
 6fGKVyesFhV7sa6nfCRHxkTTiyg/pWDoD6Fgs32Cr+4Sw+JCXhtf3BuQKfbSTXeoLXtTjr0xZHe
 wJyw0L4uyIBIqJDg7Mg==
X-Proofpoint-ORIG-GUID: duHf5uUOtb0ADfFs61VQBH9Vr5NrANGF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfXxRI3FF72aN7X
 Lwr5Szzdvnz/xcMLGNGGurvREBGo0Gx9ohYJfSO+rOs1ZjVbfFB4G4XxrISuq2AVce1yQTSyWC3
 wvq17G7WRQlvBXwxI9doxaC8Gzy6cHM=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1a889d cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=GSZ_aaFr9CW_KNNNJI0A:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: duHf5uUOtb0ADfFs61VQBH9Vr5NrANGF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044

This is a preliminary series to fix MAC/DMA registers configuration
while RXC clock is gated. Please note EST and PTP configurations
are not fixed yet.

---
Changes in v2:
- Fix rx filter selftests, including syncing rx_mode after the
  promiscuity change in the flow control test
- Drop Fixes tags: net-next preparatory work, not intended for stable
- Link to v1: https://lore.kernel.org/r/20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com

---
Lorenzo Bianconi (2):
      net: stmmac: implement ndo_set_rx_mode_async callback
      net: stmmac: keep RXC running while accessing VLAN registers

 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 15 ++--
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   | 16 +++--
 .../net/ethernet/stmicro/stmmac/dwmac100_core.c    | 10 +--
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  | 15 ++--
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 15 ++--
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 79 +++++++++++-----------
 .../net/ethernet/stmicro/stmmac/stmmac_selftests.c | 11 +++
 include/linux/netdevice.h                          |  1 +
 net/core/dev.h                                     |  1 -
 net/core/dev_addr_lists.c                          |  1 +
 11 files changed, 98 insertions(+), 70 deletions(-)
---
base-commit: 74dc3c3189899f71375c338de32aa49bcdafb264
change-id: 20261207-stmmac-rxc-clock-fix-p0-cf65c0b36786

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

