Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331578;
	b=oXDmHT8jVUIyoiqLzZd9/9LVv4H7p2mcpz83TTSb08NS4mOCX7Voh1EJmdl1qE+jgE0/
	 RVheXbkEabvFYP/EfMFtXzTc1g6ZCqX7zuZqFjeDvKOWAFo4lLhs+JFItF7JbXilFf8HB
	 1n+mTT+gOV4gFMesTwc9yfzDNCD4J/pu7H0MMmkiMnX5f5+v6l5kJqfWVuQww2JIJAciw
	 LqG8e8aesojMuX3Je7T3yXSwjkxywRQmWscgIqDicmufWAR0mpJWKCYu7hMU/mM7KkwjH
	 ASDzlmByXm1ie1+vehz/moCSEgHcYe/vLNnb/E/t7FOAPbxRajtTXFnXvr2I6gQ541g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331578;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cq7ghAFT/qhrxh1dKRCukLIrFX03T/g80iFbq1yiEqo=;
	b=ZSoUwVoG3FK7cJjpjoytHTkIbimSvUfseHXoq/8IYJd3jur8jxaiA1AvMLvOJd+Mu/Xx
	 5NuNmUPy04YxZUSq8bCsfcS1GnAMLJEl8jNCyo39DJSQSXLA8hutfvxzxP1XNa+C8LN+o
	 kAy2l+z4NtCu8dk6eLP6hgQ1ipLOgiEqrcasRm3rtzvtJSH/t0EaE8G3qVdyxJIZRmItw
	 8wKchm/uag3r90FhVfqZBFNbN5roC1TZL4eDtFJ7bxW+69zeRN8vpBoYNvq4cl/DStMDA
	 MeGttFqUvXG8oRhXLhxnjD6/H3qO0OmmmgF4A5P59X4yktkVcojw+luvF6YSlSlwJHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bjwu4Z9v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQfY5K7V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26FDD606A332
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 10:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26FDD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bjwu4Z9v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQfY5K7V
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Q3ZW2170133
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 10:46:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cq7ghAFT/qhrxh1dKRCukL
	IrFX03T/g80iFbq1yiEqo=; b=bjwu4Z9vp5IhHkrfoz48ep3QTTmeF1NiOThzbX
	qnHQmQT/GSeq9RYCB6u5Z+BcuVVYlRz1ooYJS00JaPe5PiqcPyrTKj1cwq75DLaB
	+0pO4Y2oM3NSC6p9phfc5gkfzGdSYzWnb1TKYCf7IjO9MBzeKnclIFr/LiigbvNo
	IiIU8sJMi0BTkXmcPnCpXCPXaipqsP3A8NgAnNMie1w1tuN93VX7W9+n1uDOeW+6
	eJ1Eu5Hfj5YVUDL+VOuE+wah7BylvgJyVCEbEpyBLroUYRYvlrDkdrJpEe9Sf4K1
	jEpsrT+vuxsOwVLifQZpwD7UWzSHKMCjcPFiUtZ8+qSFT2eg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja9wu1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 10:46:17 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db29d66e9eso88136137.3
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 02:46:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331576; x=1797936376; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cq7ghAFT/qhrxh1dKRCukLIrFX03T/g80iFbq1yiEqo=;
        b=bQfY5K7V4FeNFObu8gucs3y2mz/tj6vfz9/x3V0LZsEfLNdbEKwePtUsy44FKzjLCX
         8tAyy9bY+AFwwSHBrhxQeQ+dNOThZeANLbuo97jQUDclj+jcoBxYxCq5Ac8gpmKLf5Pq
         1gGErFZ4dpBSQnUy6UdET1gzskRWXNrpbOsHdrzmS2MU/qhyueDoO2s6lD4GBOCxC+ta
         VpImIfCI9CCgyG/Bane7nErEsr0/BdpQcVV16GiQcygr8sRZTsTFlvlfEegUc5q6ngSN
         bUpTvnnUM8oBhhi6z4qP95pRIl5R98IB0+lPGJjLk3hfyZDU/vEEM8KMU0isQf0f6rGq
         c+qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331576; x=1797936376;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cq7ghAFT/qhrxh1dKRCukLIrFX03T/g80iFbq1yiEqo=;
        b=xFg8eD0AXXIOEtcve7wGhUDjgPO9bEa4fgWIut+SV/HRyUD2i5/KnrN18Xp0nZ0xX4
         9ko0+9uSSyc9yT3tX58FV8Slbf7Ms/3QUQd4iELkPl99GBy4tgI6wxEQBRAzKZk6exP0
         mR6FptKrx5ZwvfMsxYJVHg2fW8sDTSgJWNvTBUyxUK3Y3+tKCa33FpEsrXQHmM5nO/YR
         1jv1pwCY4TJriqrWhwclDy7fLJ0nExWnhEr9hFFH8+mpcG5PFghkUc5X/en2Yw4NpL7L
         dHUy5vyS5IDC5W7DhTnwXABEqhpFHyQeC0dZ/pI42EacE+PRDqKcBVNYYLE9RO/DLB6y
         xHQQ==
X-Forwarded-Encrypted: i=1; AL+hErHspPT0QtNGmIqSJpH2wgd/CR8UL1h306O8EZ40XPlbj6VzXilXu09u45iUiCkVzMdzQ7C4dQVwKmUy0Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uErFu9SQZmioaZvHC0VHTcmj0Hg8Y0yYpVlt7RQvGzbL56OEQwO
	GNlpPCbV1VwZ04dW7uVgIqEFKgxK0wWEpcM/dWb/Yl8dgnww6Lkxp9476l8ZfDBuAhxWwAZUtfS
	JMCVliELIxglbIkf/zq+Z3DFpXNd6Lm6eoAJA4i+hxs6NUJTWUZzFu+GDx7ySU3UsHA==
X-Gm-Gg: AZFdTZcNeClI8Vtb/xGA/lKdevbKHMAsAnyaNQTSD7P7YAhhljJ4wK597BlBlcjr+lA
	qiMUWSPfQDtIOWsJ/HJHR7VfSIxdKxnZiaG3nHkNd7GFlEwuLmuo4IRlmhaaz5eu80cImLp5sCC
	haBVkGaDRSkAlPS836MI1gFQ+Y8EXnvCDSw2ezd6oLHib7yMnsiJstSlE7dgHKNORd3vIM7WhBW
	vefEeizviaAlrGKq1Wg8sMJjZH7gBeiuQ/iYI76TvBxY0dqNh/L4+sUS1lyHRXH4RXRS/NpMswv
	qOF1qMGNipYXfHH91Y42xXlY5mI3RhYQkOa46xOj+k03oY/4g8OpWnrBVfuUCIyZTDoxXKBGYqH
	QE+maV2PP1AIW0CxYZDlCbHg8Cxu7AElrFKH/LN5RI3vpGJMIZv5r6SWfY9rlR6+35b6/4mDQgs
	Y=
X-Received: by 2002:a67:e713:0:b0:7d2:d65f:b479 with SMTP id ada2fe7eead31-7db8e167df3mr3661384137.28.1797331576199;
        Tue, 15 Dec 2026 02:46:16 -0800 (PST)
X-Received: by 2002:a67:e713:0:b0:7d2:d65f:b479 with SMTP id ada2fe7eead31-7db8e167df3mr3661374137.28.1797331575648;
        Tue, 15 Dec 2026 02:46:15 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29591fsm2904724f8f.54.2026.12.15.02.46.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:46:14 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net-next v3 0/3] net: stmmac: preliminary RXC gating fixes
Date: Tue, 15 Dec 2026 11:46:00 +0100
Message-Id: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KuEv3YgiSI2VyldhHG0Q2uUJEhAv
 Huh7wDvQpGsUhDMhSynFt0Tguk7A37HtArpjGDgrR+dd45K3bbIlBsTf3f+0KKNDktD5HHurTy
 mOKEzOLIs2v7zE0kqJWkVr/v+AWGUyGZzAAAA
X-Change-ID: 20261211-stmmac-rxc-clock-fix-p0-4ac6d30e98a8
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX/o2ra1VqEP6g
 xEeId4xrgJ4F0Tvp9E0FXPiwklsKRVsYDF/RU3LlASP91A/JHGNqg7K0SSHT+4q3OFcxkqO064F
 wBY19PLbWktgfXOY5DeA+cSU9mtxD/I=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b211a79 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=GSZ_aaFr9CW_KNNNJI0A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: MnqgeFZJG6mSo0f9sH9Qzhw_XVsycqOW
X-Proofpoint-GUID: MnqgeFZJG6mSo0f9sH9Qzhw_XVsycqOW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX48XFF1xzfZ4b
 Iw50pHtO6JXk4wdOQtds1cAiTfI9jzm0cm3M+Xn/HlAfzKB0EUDFMWraPpms3bxxUkwnTP/XBJ1
 TDbDMN7IzXiganfySzCjEpH8y0jJkEeMwcVmXWxQ5aL50Ggb7R7iM5z5g9Z9qxWP+azVmcgXFlb
 hoxcPN7HihCYbib36gXnMpZI+bQmoi9uc87aFyGJMsX3Pa+eh7a5wiTcu1LQ63+a+2DCi9S0a0D
 c6nDzbUQgMEX27MGDljAjGjUmrbUTT+a8+Uwakq89qxt6Pgy+eZn3Lb7ECBaGNWRs14eNvkU4mL
 bnu/kVYR2Kbyd8HR1PZMMWmmhPBO1A8CYzNPRT/6GnMCOEkAyqhoiscbkbN0eOd2A+IoJqgvR8Q
 rvDIoFnN3tQKwQyLaqCnTmKKggxCZuIQLgVcTp6ZKwrHantYUIVdy8o/CduMZ2g/BjRy4eB0QiY
 7mrwq8kpgUplslfi4PQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042

This is a preliminary series to fix MAC/DMA registers configuration
while RXC clock is gated. Please note EST and PTP configurations
are not fixed yet.

---
Changes in v3:
- Fix possible race between stmmac_suspend() and
  stmmac_set_rx_mode_async()
- Rely on stmmac_set_rx_mode() in stmmac selftests
- Move selftest changes in a dedicated patch
- Link to v2: https://lore.kernel.org/netdev/20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com/

Changes in v2:
- Fix rx filter selftests, including syncing rx_mode after the
  promiscuity change in the flow control test
- Drop Fixes tags: net-next preparatory work, not intended for stable
- Link to v1: https://lore.kernel.org/r/20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com

---
Lorenzo Bianconi (3):
      net: stmmac: implement ndo_set_rx_mode_async callback
      net: stmmac: selftests: program the RX filter synchronously
      net: stmmac: keep RXC running while accessing VLAN registers

 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 15 ++--
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   | 16 +++--
 .../net/ethernet/stmicro/stmmac/dwmac100_core.c    | 10 +--
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  | 15 ++--
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 15 ++--
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 81 +++++++++++-----------
 .../net/ethernet/stmicro/stmmac/stmmac_selftests.c |  8 +++
 9 files changed, 96 insertions(+), 69 deletions(-)
---
base-commit: 8985a8c567cbc71b6645b7c24dc20b5d1df8886e
change-id: 20261211-stmmac-rxc-clock-fix-p0-4ac6d30e98a8

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

