Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637735;
	b=EBbad6SxThJHbt/8wAlbf0yk4K/P/N9Uuoh1PPd1K4XL79ZR01YgW6/dKCh6N4jiXkJy
	 cHaMvtfqojec1kmzTK0yozQsRriC2/I+KTu/YvWOPd3TBc6Q7b3eqOUyvllyxy1RlX8+j
	 +NdaWJMIyIHf+4WBczqcFBJVN+o2CC8PSOQ2AxJmivagxgnSUKAQTFhRUBP7BUkZ8eN3g
	 X0yjCVMzLpvNRlrG5u9ry82xqa6UdT5A9u4KpzHx8AVky1cZisgh1IYQeMJhIs0YoxGzk
	 dYXHMeRxQl6fqrHgE3SoouC3u7Yb77T9rHgjAC1oicj3k5Twm7oaTKJjnyPXaTUAtMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637735;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YXgJGLV/tq7pFcPwLO+zXkZwWXmmbVtvZ2wmIxSYRnA=;
	b=vi/gSwv0ojBwd7rIy9hEpwCXmfH7E6yeTVLxVOJZmSMh3Qrk/yPrfWSDYddCaOL4prHg
	 TQGIqqN3H9epYJrf5+4ekMcQz1Ps+fnYl2y+iz7+sa2qa9uuB+BdSCIx4+dTbzylvVJi8
	 OkXx1Z3p7hapQVHleSKtQAvUbRYuXeU+7ZieB9qfJujI3y2s5D1AQhbpOJB3RQhxV+ncC
	 seXwdXGBS5KdQF0XtHQ1d+b0y/YU6Z5OrEwz+sY47UsVIdnWzwsyo81pfo0d3VRVf/JXb
	 2QGSs8SU+vjLrOh8Egy1MHLORdCpt2c88ZaQk8juqB9kh2u0h3OY+8tDdKQhO1ZOadg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NYQWHW6U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S+IBY4n8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0CB606A336
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 10:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF0CB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NYQWHW6U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S+IBY4n8
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jvgv1026190
	for <linux-sunxi@lists.linux.dev>; Mon, 7 Dec 2026 10:02:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=YXgJGLV/tq7pFcPwLO+zXk
	ZwWXmmbVtvZ2wmIxSYRnA=; b=NYQWHW6UZhFXU2gFTbCEzxAXaZyhumqlei6h+U
	YkJ6GFZGHRu9x91zPJ3WSOiS20ribF77XI2RoxwAV1KfBceF4d5kHd0vXb9i5wNo
	hOLnLwfZhUskUAzTgjSowQm2hgrjkUvtsii5snogp7zqFHnxa6+O5CcwbENiHLyV
	va9ufcsfNrx1bWezG1l9WzwNySEeL0psGiGiV8UCXKe1VinNcKbFKCs/x8XCcw+8
	jbRM9axVs6eFifAZCLHvNFu2kD0LdFM29dDaZvhKlfnqZMd+YZWYtDzlxrY3AV7A
	BMzlR24lJT+XlUjqR3ErX0ndNDZl/BEDyZdWZDLKkHZK0Fbg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshptns-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 10:02:13 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a92c98adcso308548885a.1
        for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 02:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796637732; x=1797242532; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YXgJGLV/tq7pFcPwLO+zXkZwWXmmbVtvZ2wmIxSYRnA=;
        b=S+IBY4n8lok6Xf8TUCxTRVPhHta22gqtlPFcZPUM/CR0O5qNvO+mRFmvFy1C2hj6w3
         TBVhWhKfDwxbEgedYFXdQfa6n+XFm7zgySUVx+jXbpSFN12pM5Ttx1D4kuF2KwITTfgJ
         tIeN+tb5eIx+hc9gKxMrSfzbPNVk9g65MycCOrFMJgtr6U6S5aGWJnyibHfjbTYvB09C
         rbzxHyqPVgtMaCo2vF/Hw5CKkOHvNN/csNk03QUltc8LJ6B3nrPzB3sQhL9dYKoeqtYS
         ntJf6tzyUZEPG/pzNerI/7eOgzIVD9ENo0ZQNsM6K90FFEeTQ2VeZEOPoQRTUYZPyFDr
         QMfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637732; x=1797242532;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YXgJGLV/tq7pFcPwLO+zXkZwWXmmbVtvZ2wmIxSYRnA=;
        b=ZgoD4sD+eFojEccTpHUSjgrEIeXXB/pzGdIG8CcYtU2SUuXBYCcQ7x5EM8E4R58Fpu
         ZvcyEupybnQwy0hb2xYrF0IXUyaLrec12GPRVNNVZeCqaVXWJX3pIrZ1KPAcu0zhqqma
         mr2Ht/8iDd0snOqwK8TlC6ju/Bh83nu8V4SJRLppA+rkfDTojgjTai2hu8+vWWX8uXnB
         a8kMAa+3Fy+xgbUNLUl+e9pSDgrZn2WBvhgrdcvMtZBS1Dzz488ExBBBQ4XW18WsNMD4
         jKRUivp6P0qQXRGDHnyiZyJy0Y9z2AJmYoS0LrZCS7OTu6avx6rzsXNF5vo5spvkDvgz
         EZRQ==
X-Forwarded-Encrypted: i=1; AL+hErEcXwOJ/GlEhJ4ioOPbSzXbtvh7mTViGTy+LjBEzquH1w/Q2lmsgM8NZd3p3Sp7FKtBDHl5xRXtdfAlPw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8d+6ic0qhsyUMYrmQQD3y+szuXj6NAkY2QkGZHyeZnlyI1rFkH
	kdfBUB03zmucJda6/0cQ0+/SIEy6vvIw7R3LWIcNCZXw66fJB9HN3p1LjR3d1x0lMKB9g6xYZkb
	b35hi1k+8HGBKqXQD2p1xlU/gaLyhXrtmwhKkvHIJS5qC8UGNFLEaSeLtUoGVh2O/7w==
X-Gm-Gg: AZFdTZfCR1lpM5sSBsQs0xC0m+YyIGn5tBlLWR7O43TFG+Irx/m+Xc3omatMrrDOOdg
	jizYpfudoUyqheiiqP/RtqAVRgM5JesxEW0Xqpk2ebaf4aaPbjhxdQR30UaL5GF/aLU8/JPVKfb
	nXIZsZCrdpSDQ9A6GEUV3dF5yDTRpfJfy/7BlMjArd2BhtWQ+vb5J5HeLlpbt0SwqzT6jaqV0dt
	6Yf7sbocUeIQHtO93y6rf0FsPMe5dlfgYGpZJTCZBo+z4Q/CffiEfCkV1PUS03lkT9AjyM3mfHb
	2Drwg6Vgc+9YbtCz2TCE/QbQ8cRSN13R38hmdUUJRudlX8ZwM4M6ARBy3pDlGSvDdL7ou1iIKtf
	YvXOX3KPwsYPQE3+PNyqjLAOCW2OzdzpTt3Xzssc/uZh9uESX1nGkeW/ecumeISs=
X-Received: by 2002:a05:620a:6c11:b0:93e:c12d:4ecc with SMTP id af79cd13be357-94a72383bd3mr1868561685a.44.1796637731814;
        Mon, 07 Dec 2026 02:02:11 -0800 (PST)
X-Received: by 2002:a05:620a:6c11:b0:93e:c12d:4ecc with SMTP id af79cd13be357-94a72383bd3mr1868558385a.44.1796637731306;
        Mon, 07 Dec 2026 02:02:11 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm375480095e9.10.2026.12.07.02.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:02:10 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net-next 0/2] net: stmmac: preliminary RXC gating fixes
Date: Mon, 07 Dec 2026 11:01:54 +0100
Message-Id: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrCMBAF0KsMf92BNGIquYq4qONEB21akiCB0
 rsLvgO8HVWLaUWkHUW/Vm3NiDQOBHnN+alsD0SCdz6M3k1c27LMwqULy2eVNyfrvDmWFM7i7qc
 wXQIGwlY0Wf/PV2RtnLU33I7jB/2HKXJzAAAA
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
        Jacob Keller <jacob.e.keller@intel.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfXwmRyB8mxqEBX
 kP+kEf+FnUeH9DhjGI4NBot7FmPOBUAwnqQeLBOBD4icG92Wg9dqiHq5LEe56s3iKZ06aO88oP4
 fLNhJKI0I7k76yXt9dg8btl5oGCq4XY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX1pKSorZxuCi/
 34zqOqSteg58Fq7hRixRkPyUIgWA7JKfZuAf1p0GFTG2D1QVP+ok9zRG37EE7QWA3ctbA9tntL3
 LskJ4mnMZERZoZNY42mQOuVY25jbvwh00/rpvT395x3/h22iyGaT0PSsCDhXjBgu3fyjVdIRwLz
 iQsVhMa7KdSl7TROPoUN+QXQJ9nn5nU14vjwrTSn4Z373EO/a02hFSVz8GomhL8pVcYVw01O+eC
 G3KJrSK8YV8HuX1wyy/Pwt2m6NSV+jKaUw+UTl4mFKbivYA8y0rJQRzVlAczf3KUm+0q8nQf8i/
 uPuO8rH34ol8F5upGdGckQZSXQbeSXD9kfH5aaZ7meSlzdvhqK21aawu+t/BIbW+qIqnhohMv1J
 qgE9tT7wn1dMyQaaNF/wuDEsef3HTcRTcZqm5mlGTr95/4wntCC9sjgjn7Ga+AuYcJr5xm96Qrf
 8Yxu6T6e/mE4Ik2SywA==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b168425 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=ieApJITQIGwm7QG_ewMA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: NIhEOb2aJJXXyvcpAOTBahb0FJdh4sko
X-Proofpoint-GUID: NIhEOb2aJJXXyvcpAOTBahb0FJdh4sko
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029

This is a preliminary series to fix MAC/DMA registers configuration
while is RXC clock is gated. Please note EST and PTP configurations
are not fixed yet.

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
 7 files changed, 85 insertions(+), 69 deletions(-)
---
base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5
change-id: 20261207-stmmac-rxc-clock-fix-p0-cf65c0b36786

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

