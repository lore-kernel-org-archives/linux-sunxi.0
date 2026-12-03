Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796333147;
	b=NFFIfjrPJO5w6SQv4X2IJuVbkEixmO+5E9RlvyaUq9K0MEMrtMVuywzu3N50Z3U8x5GK
	 8SoXNc7pHc60Lt1kG5SwaB5MkQkRo8rXc9gXclwd9s+8m9cq0amyIo72HJ0yRq1x46p/7
	 X0ArCofxDFG/f6huiFRFR3JEIX+vjhGipwoNFI+iRiaJ+xBKfIlNM3wT8dWGOEdzEBzLy
	 59u93KoH121Nk5VRTIIHznte7q3Wlr63aR11s5UZC7z0gFEqXCyeCX4sZqwPuL1X1lmW+
	 nltkmyhcjsbLzfVvip5RNXVYLzJW5nb5aqwHitue7W0jCviNWu+vwfWZBoN8bWT6OdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S2f9nzSGSMkgXMD7aT+3ZiqJGDSrpQx4yt0sBz5choA=;
	b=q5G4CUthsy+CwhvOcBVYwEcJD+PMQE4eUzoABdflR6+xQwHBCjlMoV05rPonjYazfbe3
	 QrTCKstWY7aVXHYDDyiEi3ujo2TDl+Qp42KGTh27iBoxR7fG7D0nuUShMD56REkNSjXEV
	 TwQnxty5hM4wqYDm85Jol+oKxfym+USvAgEnf/dKEEAtMNSf2rWqgGzpg1GpLFvz530tY
	 5NT3A8faNZ8YCyTk3vTsq6PEEUoWRkXo3P29JYqCzLR2ED14ND+fbQFkjtkFJIOJ9BXG9
	 UK9YoeVrV/6QDpt+bVA5pCnE9aHcRAx3NmXOOFMb+/Q63HVPdK0w8hdOT9gSeVrHjkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lFzMTmW0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FWiCzX9f;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA78606A336
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 21:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA78606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lFzMTmW0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FWiCzX9f
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6M0I989205
	for <linux-sunxi@lists.linux.dev>; Thu, 3 Dec 2026 21:25:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=S2f9nzSGSMkgXMD7aT+3Zi
	qJGDSrpQx4yt0sBz5choA=; b=lFzMTmW0vajbud/vt3mnjgxbwHkuzV88PgEoYj
	tGOORJxJw/5ljy988eQOabbpfliBfVkSNrCSHUwZA2BKouaro4sl4ntPx7/W6C5L
	WWuVv39kHiwVVeuyD20hsbFDMnDu8N0N3gLyRhrC8p6n981W9AGrAt3g6GFFfgjw
	9OXiAtbJZkLNVLzS9aTekSHCdez1IwOtb0wSk53AKiTHZ/aXa69M/lY0xJ8JXSIq
	e28iRIAGGdyChII0Tb/kBwyYk5SAuGddULBDXFghHYP2x7UT1Bh3lldV5vFaUCX6
	gEXfwdsa8wD0bXprneDZgeelczdgCdTkPAXUXd6y6bqrvehg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20r20x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 21:25:45 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2ca2a4489so86432137.3
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 13:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796333145; x=1796937945; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S2f9nzSGSMkgXMD7aT+3ZiqJGDSrpQx4yt0sBz5choA=;
        b=FWiCzX9fM+8EacM6sUlF11Jp0VXEX/ApEkXbQjWPV2H4RT8buvW/KU0PgcHCW47k0z
         9SChoQ9NXKmaWzUltRnLAyp69sNRVhk8fI6vaqzCI095hMgA7HLXKR9mMDceiYGpdhW3
         NRE3gj65qIGPo0miUaAieJDVJWM3iCn0HvY/0TcXfiewUNrJnhe2Xx6ekQ+/ngOxXGtp
         CI9zGXRSXN7hdruMgscpE4GW/CFQW2qRPT/RSC8Jcj6l1/CjOus7rUIQqNk3oCYFtvDK
         3/p6kPa0fjK0MFxIYj5oNQYVHo6LlY+y1E7WxxEdlG5YUWVkghbqrygg2gnK0wdAOB9H
         cY2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796333145; x=1796937945;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=S2f9nzSGSMkgXMD7aT+3ZiqJGDSrpQx4yt0sBz5choA=;
        b=SjE8Jqsg4T3EDK9upUjulXhZJZUP/M82KZXwWExZ8L/kAMQtuuw3aHuH7OSKjkkGhh
         di8Gg6GKCOzJKIgqFAEnkNJEbVbL4iFfhsmTwoIiGhx5RUZfMIDBP+I/7iR5wn+3h+5g
         f980le8LeLMpIb9UgRpX2Rx9XWGznL9IEa0OmdqpjWUsTNcrdHybN2lL4QmOVpB4QYLK
         HKfGbm7NoeXP1FjvVgHE5ezyefnUYpHpmpigV8JFLIheCYnU9H4IUMkGV2EH2m2P6hOU
         oYhPpr776mEgwqgVYNFOno3LHVTv7Odxel24+Pno3LZORZr2B+5QM0788iHLsFNQired
         JakA==
X-Forwarded-Encrypted: i=1; AL+hErGFK1x0Um58QDQcdTs/e0UnJrkjs0VRtQbGLB/Ueq5iYKRFfNZB1zr6xiolsQda/uUTLRDlPLaFSM1f/w==@lists.linux.dev
X-Gm-Message-State: APuU4Z9NuvmWdOx4R/D7yokTW9dCNiC169S/+QUmPwK0bE5xGTz8uaOw
	RofzxL9QoL/JUzGbq3BjRFFr7xBMj/8kuydGKODBaYVJtsqK8tUstKUtLCGtPJilPkAnVmpJruK
	g77EcEtJkq3OxuL/8PvyruLJ5qTDeOSV6gfgrMbBHLUTrTN+kcGoaxA5D1EftF6kbLQ==
X-Gm-Gg: AZFdTZfI/OMxAp7btUwQuqb5Sjn04qqocxhmBxaNUWuj7SpMsJD8K5I1hcoSKpE/N4g
	N2IwLrBTHF66wrOuO/qDEEJcpfRtYl2eESxpH4pbkxuLyFnZ18XrJuZ6AgsOFr3VsDGRHAgQnm4
	HAk/V6ONdJ3r+obGpOqjJZZ8vO7hX39/Vv9KgUVttYw4e7g1ttCN0TTAcf4GgbTWGDfA2KIJP62
	hMnq1pMJbA/qXGhIa/9ldDJ0Y80UZ/iKlI50vGVv9h2dPn5xyjDrLurWRo6buKJSrK3ABoubMtA
	CZax9ZUl4R5a8sebURLHCdoqFCr3sOevUKeKuiIfT7YbWVH8uBs4oYdUyf72rgO9k8iOwkdy8/+
	lapDk+NpHcLCvzWvRy1fXQOHHpALacxbuOqbnlf4ce8kl8tboWR24Bbmoxw==
X-Received: by 2002:a05:6102:5813:b0:7b2:508e:3d57 with SMTP id ada2fe7eead31-7d72b3688c2mr30160747137.4.1796333144781;
        Thu, 03 Dec 2026 13:25:44 -0800 (PST)
X-Received: by 2002:a05:6102:5813:b0:7b2:508e:3d57 with SMTP id ada2fe7eead31-7d72b3688c2mr30160726137.4.1796333144200;
        Thu, 03 Dec 2026 13:25:44 -0800 (PST)
Received: from [127.0.1.1] ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm1383440f8f.43.2026.12.03.13.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:25:43 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 23:25:26 +0200
Subject: [PATCH] ARM: dts: allwinner: nanopi-neo-air: Add LPO clock to WiFi
 pwrseq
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
Message-Id: <20261203-arm-dts-nanopi-neo-air-wifi-lpo-v1-1-e768313a9e9e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3NQQrCMBBG4auUWfvDNJUqXkVcpM1UB3QSJqJC6
 d0bXH6b91aq4iqVLt1KLh+tmq2hP3Q0P6LdBZqaKXAY+8ADor+Q3hUWLReFSUZUx1cXxbNkpOk
 8Hiee+RSYWqW4LPr7H663bdsBGLhtmXEAAAA=
X-Change-ID: 20261203-arm-dts-nanopi-neo-air-wifi-lpo-db864b0c0720
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maxime Ripard <mripard@kernel.org>, Martin Kelly <mkelly@xevo.com>,
        Jelle van der Waa <jelle@vdwaa.nl>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1907;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=9HtrGrcrTJInwtOsHCSklhENHjFgPeCtjUTaAOPP+5o=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrEd5VlqPya+dT6NaxkAB62UOhzkJMZUiHCppdE
 UzqxtCu+mGJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxHeVQAKCRAbX0TJAJUV
 VkjIEACstXKstnH5rdvEJeURBbBf7V7lSjokLbIpSlk2D/tm4NglxCVHGkNL2xyMrqtRJoO8fh/
 DEGQZgwnxKj/Yj/Pczmmb27qLWPPD5UIEq+u2AGwytZwC2jUDbe+H6cYyWLq4y56UpahXamno6U
 o0QOGAJXUDKR8QgswVSo51DWsXSCiKIuN26YqGtTnWlZU9mNRKZJggLAZTw8JepJFHmMoIjh9wn
 UTZNhOaLv9tGS4h2fffH2qO/3Xt5eFTkAVFqlzTHsMgSH4LN4aapXpuWg0x9k4cI3DjaeI1VJPg
 GtKUrmJrJJ1DnFsSCEYGOvNGdB8Mu2rW2qts46Eejjr3qo0G0vRgkvO1rSqFGTaCTaDPSTsglek
 41Hmic0ssZ/Ec0eC7BSosuVGH3sWGCL2Am1rnG8UPjl9z+7IFzT/cLrECglWRJ4ZDul8gqb1qzN
 Fk55Ca94VDDvgg6SolMjUzT16ZLN2R49O5t2YBCzCDDiT8pWTtMkRDntT++WOWPEvzBFVICLjie
 RVDibOyV2kxRCNMUq3IMQqxYqzbZ/oblAp1LHGjpNUQfQAegkGSqBtfnWAkrgA/zRQpJR89+a5X
 /+NXvE9ejaQOYm00IUN467LhMOz59ITgMxaXGnTneQRY2y1MuSB59wKQyKg2URYx59kB1Swy2BW
 nYQF/BZJ7FQaeEg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Authority-Analysis: v=2.4 cv=YYIodARf c=1 sm=1 tr=0 ts=6b11de59 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=DdMHk8KXRaCAtrCsSC8A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: PmIHS-6NHzYY5d3RJOij5Iz_aCvO_bhs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NSBTYWx0ZWRfXz13BbKU/ILz5
 8NvQXIpcxw+UD8aHuye7Z/k0HKcrZbt1TgoR0cAM1GSGFLgSbFwJmT8EiQGf8qwVW2NDFzBzkaj
 8ljOcrnLfMn671Cjhj8XLruj4dutz4Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NSBTYWx0ZWRfX7eHSDp73Fjyz
 RhZTH9+RlMemq1Jp2XyVhIPQ66eZ/wMxWqTfa1kStlG0zwDayQW+zZvfKTpDxMTVAVz5ha4ytAh
 bkPK3OlhJVZXpbgOQJfb0o9Epcq0oIOx8q9PryO8YZhP3VnstXaLMMpFjOHyidjkAtwf5nBGx6s
 p8o1+B5TezOYj7T3OuAO0VQoWI+utlZ2B6mE27ETZhEkM1HqFPjSXjRaBjJXa0kclKgpT5QuY8X
 ZjGp/qrwmN5mF1iO/Ht/sWeETJ74GN/jrpBDg5NVf+68yfha8UqVO2ENT1JkY92eM4MBe0ZJUYT
 Dy//YGd4htbBg3V0gAWzlnt831VrHOrHNju+Ds5Jpmd5RmfKcZoRvDQ0hkUMGqceWVKiJdErF6k
 +26inl5PnaZnrlF4i9x1Vg9iGVq3i9oMxhh5z3SO0qAG4LS688bQrB0/9IxrS4VR5m+ofqTDTrU
 4IxSrvDHX7MCNSAkwYg==
X-Proofpoint-ORIG-GUID: PmIHS-6NHzYY5d3RJOij5Iz_aCvO_bhs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 lowpriorityscore=0 spamscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030085

The AP6212 module on the NanoPi NEO Air needs the 32.768 kHz LPO clock,
which comes from the RTC clock fanout (CLK_OSC32K_FANOUT). That clock is
currently only referenced by the Bluetooth node on UART3, so nothing
enables it when brcmfmac probes the SDIO function. The WiFi probe then
fails with:

  brcmfmac: brcmf_sdio_htclk: HT Avail timeout (1000000): clkctl 0x50

and no wlan interface shows up, since the Bluetooth driver only enables
the shared clock later on.

Describe the clock as the pwrseq ext_clock, as is already done for the
same module on the NanoPi Duo2, so the clock is enabled before the
chip is taken out of reset.

Fixes: 88c23c05ef18 ("ARM: dts: nanopi-neo-air: Add WiFi / eMMC")
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
WiFi on the NanoPi NEO Air does not come up with mainline, because the
LPO clock needed by the AP6212 is only enabled by the Bluetooth driver,
after brcmfmac has already given up. Add the clock to the WiFi pwrseq.

Tested on a NanoPi NEO Air with v7.4-rc5 (multi_v7_defconfig): wlan0
comes up and associates, Bluetooth still works.
---
 arch/arm/boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts b/arch/arm/boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts
index 9a2742363cd0..ec9f986ded7e 100644
--- a/arch/arm/boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts
+++ b/arch/arm/boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts
@@ -76,6 +76,8 @@ led-1 {
 	wifi_pwrseq: pwrseq {
 		compatible = "mmc-pwrseq-simple";
 		reset-gpios = <&r_pio 0 7 GPIO_ACTIVE_LOW>; /* PL7 */
+		clocks = <&rtc CLK_OSC32K_FANOUT>;
+		clock-names = "ext_clock";
 	};
 };
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-arm-dts-nanopi-neo-air-wifi-lpo-db864b0c0720

Best regards,
-- 

Abel

