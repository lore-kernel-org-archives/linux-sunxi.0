Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331581;
	b=SpP5E1lMKiw8lByVE9ovNlmGvPuPRY4wG2qtj+j20O19vwab1onmmvnYSVlSLCVBdK43
	 Ma9L9qkbpGuNhICMVKGjmxeg2etZxs46eAPwlv8Ude3kj/5b8MQ+xNvZK8HcdV1m5ukXy
	 RM4xspPv6oA6k/AqvZ7LI6w6c2tnrFqjJ0ce6zAuOQrqbFbXyr0FuAeV5Bfiy7snLrBqN
	 MXJXwvig5C4pl5PIhODEv/T60pilA3rd2QrVWftkSkOD9mXZf9p5m02TcQp0uqFbT95Ki
	 HTjkJI/TTDCeXzAG+oPZa4p+/ZPnvPY35ZIYuZ7iFwQGXg+vbnb1GjCNKHONl2ZykIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331581;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oCUOvxr6BN0ho76+wsrma3TqzY4bEb3eSiS8sEJkAuo=;
	b=FzR9Z4EOI/GH74SpKt7XQdYJBzLXq/koAiSTJl21b7kb8/UT39BvTXJq807ymubvF1nd
	 eWtYzj1occSnXmCKKC5PdN/tRwypAWKU6pVrstIN+Yt0KgPVRPhdJD/hJ7ZeiH+mRb3wi
	 5B/4cf1iGFvxp+/hyiA4emeNEFqCut5oyvUVJ7l7/lHydknt7FNgJjdZtRq11Oy2orj9M
	 4tUkxQ13RMMQ2dVFoS3X4fYRCXlTJsvbLAG6RK2eW+a2bxOcJGehCncSl6BrR4xcpPFxk
	 gJEcGnnsLcy1VYDEXj1+hT/5pEZH3IwLspP562/HENWgVyYckudH/NNVGJE9ml6glaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DZMjGKNZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImaPNhzb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F903606A329
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 10:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F903606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DZMjGKNZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImaPNhzb
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9C2W94125722
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 10:46:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oCUOvxr6BN0ho76+wsrma3TqzY4bEb3eSiS8sEJkAuo=; b=DZMjGKNZt36WWk9M
	pY1UH1ynhlzsL/fHVg/11JtzJUYPLk7vLWKtSEYt8tL07yo8yvZF2H+BNoaEUj3o
	9HUZeu8AhIiMNuV0+tttCnII44xObycsENFFz17rQpSZopE5zwjft5S4xHXtfFkI
	mz6Fu2JL/AY+m22AKbQSVcvwyuklsK55p9v4VanFj0lEXiMyi55iDvLIrqdOkgdv
	IgNM1fdOtmslSY62ogxOcTO7kPEu7zFVSz8zJmAstPaYxfSIXL0Zbcd/MbjJA1TV
	SLCdUD4vzn03ISFsH+MQ8G40U7tCHnk5URaIBpR4n5ZjdzA8avsXIC2zXY1bdWD6
	Uqh4ww==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2at1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 10:46:20 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2cba05824so381653137.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 02:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331579; x=1797936379; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oCUOvxr6BN0ho76+wsrma3TqzY4bEb3eSiS8sEJkAuo=;
        b=ImaPNhzbpVyyDDP6eKU+etgFYT09kHcb9ZDUqTKiAHx/uT8+6K5TI8fIkJPSP3qJxe
         1Gr5WroG16Y+11s5Y6VHiVY1nVKmccSuSWtNgXduoCyR5tHPRxOhYLKQcDypGBbGyR8B
         +yY1uyDxOx+9M2y1AixyC0mqDPNOBAQkXaxFt1AsWVlcOaJAXQJLrljTzuEhBZMfgCKM
         5I7WTx/7kctiJyLYBleqS9U/uje0w2zT0dxyKjeTQ+hFByPpyksy3qdw+6VwpFDlWGbb
         T8NSXAxUThh+wxN+zmUD2n4QHd8REVTIewysnZt/WfXjkn3fMeCClmq0yvmVokj9PsA5
         JK3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331579; x=1797936379;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oCUOvxr6BN0ho76+wsrma3TqzY4bEb3eSiS8sEJkAuo=;
        b=PsU8cxExDW8zpvIEwEycwW6Nq0cScrGPkL0ciSvFNOnEjZ3sU+xFq3z/Q3KB6RXIjL
         qZ3swxcmZdLjIJcdTwgha3eoUHbvDntukdmEC6nTcjAo8Ad5dVeevovVO1nKukw4WI1P
         HV1K3VRI5az8XWyilAHUhq6SCq4r4l91MqVM4zruExWkFQ9rE6yhGE1rklsGOYFZ8z7g
         2EuThEQjsahAKLORGESgN3M0qb2tz0a7lI0DDBjH5U0xG/bNakJx5U5zne5Z2ooKINZv
         nnOcrR4GSqYpAFVdwIhA4IKE40cKhnGBUszjadnJmF4Ta0bURTVwYGpSTkb0qmrFROas
         41Ug==
X-Forwarded-Encrypted: i=1; AL+hErFtOFKnYZ/3N2PXBwKZYpOP2GHGQoFQC+VvNz5wr4/oX9p6JQn6ePLcRcNAM1b03oKsXf60o8wzka8+kA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEXMwqmTqRSJp99Qv5ISieJzk5nqgPnFmfooWjk+ylmGKWzfmgr
	nUWz3X/dzDCntpc3ewQnPQtAFB1bgZMRpuaCSLlXLHMQOl5xWkcYfbcTgLET2hbkIwDAB3TXizh
	th4QeyXdraUYU7ZitJPwCm0tkZBjZDGQmRm5AGITkIKPzECtXDHANQxDUizAAzYCkRg==
X-Gm-Gg: AZFdTZcD+gli36XI6jTHZcorov8qIYJWqCKmBIa1GGvGL8vmIUdXzTyj2nO7qs+V8aY
	fPn2/WKeKDbow29E8ay+heGnKeKCGY94BoTQa45bOwrnJWOwnhm34Pj3QY2DtP43go7SEIRG4vE
	i7T+BQ4H0Qif7hNYA1mv/1fbuvUmOeWDWZ+G22BbF5VXZ6Ea02/moIXaWGKLzlY/8H4Nf8DIzY3
	XDcbRmbgPie86mD7I4qYfao1HO+3fKG3JOoO1Fdq9EogqpL7XWQy7/NpL/A3OHidLAmWN9JjtQa
	udwn+CKBTQya4ihO4teAEHtmGVIVuMCXZbI1ZO8xAqQxvK41wL/R7b8KNrG3JgEaNS4aZIIeZsa
	cjpvcYjWveCrzWMBHj+kbi2qFDtSBKTXLQYg3GCwou3c/qRHAdOJVL3PeUE68vL+Rt70Rqo4Tzv
	Y=
X-Received: by 2002:a05:6102:f82:b0:7db:142f:23a5 with SMTP id ada2fe7eead31-7db8e1b1131mr4454015137.33.1797331579458;
        Tue, 15 Dec 2026 02:46:19 -0800 (PST)
X-Received: by 2002:a05:6102:f82:b0:7db:142f:23a5 with SMTP id ada2fe7eead31-7db8e1b1131mr4454001137.33.1797331578949;
        Tue, 15 Dec 2026 02:46:18 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e51e8a1sm2896496f8f.17.2026.12.15.02.46.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:46:18 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:46:02 +0100
Subject: [PATCH net-next v3 2/3] net: stmmac: selftests: program the RX
 filter synchronously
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
Message-Id: <20261215-stmmac-rxc-clock-fix-p0-v3-2-1abd8c0394ad@oss.qualcomm.com>
References: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
In-Reply-To: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b211a7c cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=RlGpcuvizu8YOXPi07cA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: _uRfNJUfT-iqR-9iQcdo099kg06GAxqg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXyBFOnoXdzE0E
 IWgFKF+PbFKpeQrx7I2AZSOedClLqnOo2xAOB5mgvSKqVB/7pAKGhTr2Z3YOd1/vS2VLQJJZG5J
 LuffeifvoUEjkC8n/qJq8qoX9UNppeZ6ABp/O3p9FsVlozY9jChMS+gTbWk+No1hPlVYgt00yHk
 MHOig9OLktAo6mMR++j4TTWzK0CKAuwOHKq38qhKCmVxaoGltKJHxeSPJyJSTDUfBvI6RsQiALP
 SefPni2LUqeqY27ymtROIL+3RtZ8fZdEZVjS32qP6b82D4lddBRfnC9JYIx1ydbF6V9QVmOm7nt
 46C5wJ3F+DpFHJ9paRopXMLejhb5YtiOXrCCqApdlLGBcy1CECJFMHEZnRdt81xu3ff65OMs6IW
 wDVu3x9aGnU2c4DxiZURAREoN0w5fAcXy8XK833ndwQeCSnu9z/Pf8bG+Ylxt4y+M1nfL/xAeBl
 FUcXo5DA+P68bdExfxQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXwYqst+s7DwbW
 SjFM29CAxdaq9VuA634Vir9Gf19/5V/nOknwOSp7a7RtuzOhP4P5hM+11WUO1dTJyUvBXUG5O3y
 UMASkj6jk6xxVFKyejimhcUHlwxA38I=
X-Proofpoint-ORIG-GUID: _uRfNJUfT-iqR-9iQcdo099kg06GAxqg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150042

After the switch to ndo_set_rx_mode_async(), the rx-mode update triggered
by dev_{uc,mc}_{add,del}() is deferred to the netdev work, which runs
under RTNL. The selftests run with RTNL held (ethtool -t), so the
deferred update cannot run before the loopback checks: the MAC filter
tests (hfilt, pfilt, mcfilt and ucfilt) time out, and an address removed
in a test cleanup stays in the hardware filter for the following tests.
The flowctrl test is not affected, since dev_set_promiscuity() already
programs the filter synchronously.

Make stmmac_set_rx_mode() non-static and call it after each address list
change, so the hardware filter is up to date before the loopback checks
and before the next test runs. RTNL is already held by the ethtool core,
as stmmac_set_rx_mode() requires. The rx-mode update queued by the core
still runs once RTNL is released and reprograms the same filter, which
is harmless.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h           | 1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c      | 2 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c | 8 ++++++++
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index db5d144adbc9..d682c5dc3d83 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -425,6 +425,7 @@ int stmmac_get_phy_intf_sel(phy_interface_t interface);
 int stmmac_resume(struct device *dev);
 int stmmac_suspend(struct device *dev);
 void stmmac_dvr_remove(struct device *dev);
+void stmmac_set_rx_mode(struct net_device *dev);
 int stmmac_dvr_probe(struct device *device,
 		     struct plat_stmmacenet_data *plat_dat,
 		     struct stmmac_resources *res);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 10ad63211c1e..38d34d6d47d8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6341,7 +6341,7 @@ static int stmmac_set_rx_mode_async(struct net_device *dev,
 	return 0;
 }
 
-static void stmmac_set_rx_mode(struct net_device *dev)
+void stmmac_set_rx_mode(struct net_device *dev)
 {
 	struct stmmac_priv *priv = netdev_priv(dev);
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
index df696e2c1528..4e07752ea9e2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
@@ -621,6 +621,7 @@ static int stmmac_test_hfilt(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	stmmac_set_rx_mode(priv->dev);
 	attr.dst = gd_addr;
 
 	/* Shall receive packet */
@@ -636,6 +637,7 @@ static int stmmac_test_hfilt(struct stmmac_priv *priv)
 
 cleanup:
 	dev_mc_del(priv->dev, gd_addr);
+	stmmac_set_rx_mode(priv->dev);
 	return ret;
 }
 
@@ -665,6 +667,7 @@ static int stmmac_test_pfilt(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	stmmac_set_rx_mode(priv->dev);
 	attr.dst = gd_addr;
 
 	/* Shall receive packet */
@@ -680,6 +683,7 @@ static int stmmac_test_pfilt(struct stmmac_priv *priv)
 
 cleanup:
 	dev_uc_del(priv->dev, gd_addr);
+	stmmac_set_rx_mode(priv->dev);
 	return ret;
 }
 
@@ -711,6 +715,7 @@ static int stmmac_test_mcfilt(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	stmmac_set_rx_mode(priv->dev);
 	attr.dst = uc_addr;
 
 	/* Shall receive packet */
@@ -726,6 +731,7 @@ static int stmmac_test_mcfilt(struct stmmac_priv *priv)
 
 cleanup:
 	dev_uc_del(priv->dev, uc_addr);
+	stmmac_set_rx_mode(priv->dev);
 	return ret;
 }
 
@@ -757,6 +763,7 @@ static int stmmac_test_ucfilt(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	stmmac_set_rx_mode(priv->dev);
 	attr.dst = mc_addr;
 
 	/* Shall receive packet */
@@ -772,6 +779,7 @@ static int stmmac_test_ucfilt(struct stmmac_priv *priv)
 
 cleanup:
 	dev_mc_del(priv->dev, mc_addr);
+	stmmac_set_rx_mode(priv->dev);
 	return ret;
 }
 

-- 
2.56.1

