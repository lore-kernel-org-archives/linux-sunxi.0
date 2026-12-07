Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637738;
	b=qMn0Wc+pvRjWQu5lftGr3+qEWrCPKvvy4I5LjiDJoFr0h/HAzf4Izij3gyNDdUmWOxVY
	 wtujG2yDmkK1MuoCQ+RsI6/oRpOnIOj3tpIi/JPwmEkNmNdzRscegZulDeAD8lxihw9AQ
	 3T0d4BORR5AtRDYzajLnLdLu5E1Gks0pBU0r6AmuJ5ojWvN//WyBkKVmALaQC5voIPZ5m
	 sgXYaXSeoxauJrWSn7eUwtIeZoCiF2lW8u3LQ7SwHZOc4RmzN0VV6rsy58wl01MlRDxmr
	 pjy+WzbQ+xNSzFIb+eAPbge85SGOZBQfNWgNJOQ9QkbDsVRgCKvn/W/KwE1OL94fQiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=E1ic4WmHZIis4hPdgYPmlgbhYLzWQTR7NE/ISctY8tQ=;
	b=kXaHeUgHrGVmalKZS+zF4XjeBBJmukh4lVZ+r7mwQZfA1EwryUrddif1QhiwOmrOd2D0
	 6fO1a7z4itAJSzIuYpXuSpbh/pfQrTGq8JZWNvDUT4mIvXzqls1Ul78+6B5Pnt97kRXOB
	 ah1yjpSCs/EdSKPhqU23rKGgGZytm4nKAHxyQyDvkLitYXhbkrTsixWOZezbHxHUxtiKH
	 3fIN1kvay7FRN9egmJocQ5cH0mF/DatL9t2QMAmJ91ByqyqZv8n/KXpmqzvwfGxL8cphr
	 mkXa9tNuurJZ7gPRVH3/jKRlMjs/rBKw6KhQVNzYJfUIMNH4/p78GjOulMQ6rNnHBwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MTOV7sWX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jOVBusI1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4E7606A326
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 10:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB4E7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MTOV7sWX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jOVBusI1
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jtWd2933014
	for <linux-sunxi@lists.linux.dev>; Mon, 7 Dec 2026 10:02:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	E1ic4WmHZIis4hPdgYPmlgbhYLzWQTR7NE/ISctY8tQ=; b=MTOV7sWXoOlFVVL+
	+si2R5jnh1pH5V/9x4oX1shuJpQy+I5XzEaLVBYT47HTKYqD2S8nybweQBlAmSiU
	GODMGb4zthxbmYJadWqAm0+9mDKYHsq8zeSd8ke+l/+AKJ/Sb1hS/Ei/7Bky8iPb
	QLOP4jM6l/aVQxPj7S+/jjb+1UOEHpLjpEIPNAUFhCFSgp53B6az1VgyNUDIu0kh
	ccF2lCFM2Jsx1Ltzyk0PhILHk7I2MRIkQp/EusojGIjbobBXXiyz4hWrkeHV0dUd
	tbnIHMnLwJCXUOxBiYxe2CLHusk6bGR98bjIa9jQniZXt/crQRR5GuodVXoeIhRO
	BidsBw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc6yd7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 10:02:15 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db196d1845so693587137.3
        for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 02:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796637735; x=1797242535; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E1ic4WmHZIis4hPdgYPmlgbhYLzWQTR7NE/ISctY8tQ=;
        b=jOVBusI1gZMciHnHG67c8cO3zc4SGJ/qvq74rtFocXgbGTHIBGsnwp+vSjV3Z46pI9
         YNiful+J39IApq40tAMsOQ5OCBrb6ug/kPvh/Xx0fB9dU4yFxiqRMEGIucbUpBuTFHlH
         /jyusYtvMm8+o0a4LDSoLiXBdOaXtAFz3djcxIoza0JH5i0+A1CN5TpZlif2XvO3oMxw
         6r1EyruC6WbVypavNACETPNInvEyHiDjSaHgmnqaQE7Hgz7+2jk6YB83xzpUozEqwvFy
         PXLRdF1Gj6i0sHmU3p45HtWaMqpAj/ELytTAB7mGS5dv1sio96WvLaybd1jydMt6dr0x
         P+iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637735; x=1797242535;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E1ic4WmHZIis4hPdgYPmlgbhYLzWQTR7NE/ISctY8tQ=;
        b=EAtqsK0empj1xbt2bB+qcVAGcZ5DZJ8S1eTISSrb8UH1NohGORrtfPar0y5HZevSh6
         arX0uhGjue+mDvioeLZJEipG3TJjPF1OvcMr6SMppkes0QJ0Pi95jkPbzzqwnUrLIbdv
         99ie8qLgxLaPpvu4PZjjOjkKrjHgo0LMxn94YWxQLhcHhraqtH9gRVx6pgIv4i05aNBD
         MyQmf9hE7eWbe/pa0OEmSlRtVjofFPhSki+XZ/4Lm/Ug80IIfBwKTZvPnBgOQBWF+xgF
         YR3ah/IkoHtF9s2yQr/fDKLty0hYfUxF9zCAIC8l3DD80VhXl3oGy4XghEPyvdJCUNnv
         lTTQ==
X-Forwarded-Encrypted: i=1; AL+hErH+WM+vKImmFCK5FKUw0FjBjagBE67DSfaILVXYRFCiT0Bh07Uz66YhkcEHKiQwlnFOgBPTyFaFrZjs3g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGHLQ45g1vnftnouSCcafSQlcUbrGmLc2vPZmaLp6UHM9p1Gr3B
	u2zYKWRzsPvEilYV7vd2Coo4hxLNRfIX7shUJmenZPMTkI+ll2wJH84D16AgMpWrOiYTGauVW8q
	afED9QUgIhc4g/8QrTlTRDMbr2LTxbA7AjihmozRd+aFyKAnjzH40d+ngZJ69qvekSQ==
X-Gm-Gg: AZFdTZcwG2KNSrYI+7iyM2LJR623CTWPWCTaoEs6lMG7VglCYLWBX2KGEJKRw/bpKvm
	/0zmYsFpVfXbcQdJxJekn8jGa2Ot+rHtrH04DZ/LshR2Rf30T4e3arATLYqorm8FQ2zSuvwvlpd
	3ou7iXZOONei/4CU3eacvV+aQZnxNVNlbr4CE3TGafjCwW9uxwCPQI8Tl1Lq02NRyGfG9l0Mx9k
	HgXL5lhU+QE+A8QNdDmx7z3C9xAc3tG1VCFxp6nYRjtsEHLtB1+FNlmBogPtmXRESPz1lPWtIIS
	BQ+vErIg06xS5hCAE30yd10sZ1SQBgEu7nVsiFjex7yYwCS06Lsj5elLZXadGQ/YW7ev8p3R1B1
	VSaO96ZZohgUk/10ZoCOVmfZx/n4J/rXPqOBm1A+fL2LyPVTesFBrHrG5oKuhb6c=
X-Received: by 2002:a05:6102:418d:b0:7b2:f3ff:6b34 with SMTP id ada2fe7eead31-7daec5430d8mr8806289137.1.1796637734962;
        Mon, 07 Dec 2026 02:02:14 -0800 (PST)
X-Received: by 2002:a05:6102:418d:b0:7b2:f3ff:6b34 with SMTP id ada2fe7eead31-7daec5430d8mr8806259137.1.1796637734430;
        Mon, 07 Dec 2026 02:02:14 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm22980848f8f.22.2026.12.07.02.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:02:13 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 11:01:56 +0100
Subject: [PATCH net-next 2/2] net: stmmac: keep RXC running while accessing
 VLAN registers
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
Message-Id: <20261207-stmmac-rxc-clock-fix-p0-v1-2-9ae54485710b@oss.qualcomm.com>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
In-Reply-To: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfXyaAGvyuFh5OD
 3ohN75EoAbeaFXLo8hECTWD6JVL4tJeita9/48IunmiNWb/w48M6HT8VsFBGClNJ4Ik2WmxPwrL
 8odxLc4FIO8wS5GccT8LP+Ga1T+ICL0=
X-Proofpoint-ORIG-GUID: fAQCj0LgA9YPFcjMcu7rGJH4PGkNuzpy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX352ORJK1LhrN
 GCFFDWLzNgeQGfNuZVJG8N2mEwI46sgMoxZI9x9dJwOh59oe5l5z2iBsrBcrleH0w/uugAOO1sK
 6Yq3AWy+AvRCyWaXua7NY8f4//yM01FNyIoju4DlL1kKIq3FQdFOaeJKpXyluteTM7B5yJNOhti
 Kfm9MIIlZCKI7ENu4uI/VLJnLs0E6zgiOGoZjhYzfIcnhhhyVAt4DYFl5Tw09/ElkUW8Kr1ttAC
 KYKwVT+fcCyB6wXXqKSr59yEI27q0akFGvmtsWGBnN9QLxQKJo/nHucFJcr2PE7j+Uli+pRhuCh
 npjn+M6eqRro5xT+mUvUfnlOBVvxLe16SSPK7O74VAGA20bKPn55O0pm/ZuuF23D/06PxK3+CSC
 YGiGyEM5X0bQj9ZqHgWzvKB0ejGObp1mnB0J1ccXMIZ/DeiQxiti13L2pZi8XDMFhRVYwa/n/vA
 5pa4nmECdXGZxWlMNdw==
X-Proofpoint-GUID: fAQCj0LgA9YPFcjMcu7rGJH4PGkNuzpy
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b168427 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=u7bVImmEnezJjyx7w_YA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029

The DesignWare MAC needs the receive clock to be running when the VLAN
filter registers (MAC_VLAN_Tag_Filter, MAC_VLAN_Hash_Table and
MAC_VLAN_Tag) are accessed. The PHY may stop RXC during EEE LPI, so a
VLAN add or delete issued at that point can time out and leave the
hardware filter out of sync with the software VLAN state.

The VLAN callbacks were left unguarded (with FIXME comments) because of
the assumption that they could not sleep. They are in fact invoked in
process context under RTNL - both vlan_vid_add()/vlan_vid_del() and the
NETDEV_{C,S}VLAN_FILTER_{PUSH,DROP}_INFO notifiers hold RTNL - so the
PHY RXC clock-stop can be blocked there with
phylink_rx_clk_stop_block()/unblock().

Block clock-stop around the VLAN hash update, the per-VID filter
programming in stmmac_vlan_rx_add_vid()/kill_vid() and the restore done
from open/resume. Also hold a single block across the whole
stmmac_hw_setup() so that its VLAN, RX parser and RSS register writes are
covered, instead of the two narrow windows around the DMA reset and the
VLAN mode setup.

Fixes: 4218647d4556 ("net: stmmac: convert to phylink managed EEE support")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 42 ++++++++++-------------
 1 file changed, 19 insertions(+), 23 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 3a00e4a01394..ed60da4d3387 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3769,15 +3769,13 @@ static int stmmac_hw_setup(struct net_device *dev)
 	/* DMA initialization and SW reset */
 	ret = stmmac_init_dma_engine(priv);
 	if (ret < 0) {
-		phylink_rx_clk_stop_unblock(priv->phylink);
 		netdev_err(priv->dev, "%s: DMA engine initialization failed\n",
 			   __func__);
-		return ret;
+		goto clk_unblock;
 	}
 
 	/* Copy the MAC addr into the HW  */
 	stmmac_set_umac_addr(priv, priv->hw, dev->dev_addr, 0);
-	phylink_rx_clk_stop_unblock(priv->phylink);
 
 	/* Initialize the MAC Core */
 	stmmac_core_init(priv, priv->hw, dev);
@@ -3790,14 +3788,13 @@ static int stmmac_hw_setup(struct net_device *dev)
 		ret = stmmac_rxp_config(priv, priv->hw->pcsr, priv->tc_entries,
 					priv->tc_entries_max);
 		if (ret)
-			return ret;
+			goto clk_unblock;
 	}
 
 	/* Initialize Safety Features */
 	stmmac_safety_feat_configuration(priv);
 
-	ret = stmmac_rx_ipc(priv, priv->hw);
-	if (!ret) {
+	if (!stmmac_rx_ipc(priv, priv->hw)) {
 		netdev_warn(priv->dev, "RX IPC Checksum Offload disabled\n");
 		priv->plat->rx_coe = STMMAC_RX_COE_NONE;
 		priv->hw->rx_csum = 0;
@@ -3860,12 +3857,11 @@ static int stmmac_hw_setup(struct net_device *dev)
 
 	/* Start the ball rolling... */
 	stmmac_start_all_dma(priv);
-
-	phylink_rx_clk_stop_block(priv->phylink);
 	stmmac_set_hw_vlan_mode(priv, priv->hw);
+clk_unblock:
 	phylink_rx_clk_stop_unblock(priv->phylink);
 
-	return 0;
+	return ret;
 }
 
 static void stmmac_free_irq(struct net_device *dev,
@@ -7112,9 +7108,6 @@ static int stmmac_vlan_update(struct stmmac_priv *priv, bool is_svlan)
 	return stmmac_update_vlan_hash(priv, priv->hw, hash, is_svlan);
 }
 
-/* FIXME: This may need RXC to be running, but it may be called with BH
- * disabled, which means we can't call phylink_rx_clk_stop*().
- */
 static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
@@ -7129,12 +7122,14 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
 	if (be16_to_cpu(proto) == ETH_P_8021AD)
 		is_svlan = true;
 
+	phylink_rx_clk_stop_block(priv->phylink);
+
 	set_bit(vid, priv->active_vlans);
 	num_svlans = priv->num_svlans + is_svlan;
 	ret = stmmac_vlan_update(priv, num_svlans);
 	if (ret) {
 		clear_bit(vid, priv->active_vlans);
-		goto err_pm_put;
+		goto error_phy_rx_clk_unblock;
 	}
 
 	if (priv->hw->num_vlan) {
@@ -7142,21 +7137,18 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
 		if (ret) {
 			clear_bit(vid, priv->active_vlans);
 			stmmac_vlan_update(priv, priv->num_svlans);
-			goto err_pm_put;
+			goto error_phy_rx_clk_unblock;
 		}
 	}
 
 	priv->num_svlans = num_svlans;
-
-err_pm_put:
+error_phy_rx_clk_unblock:
+	phylink_rx_clk_stop_unblock(priv->phylink);
 	pm_runtime_put(priv->device);
 
 	return ret;
 }
 
-/* FIXME: This may need RXC to be running, but it may be called with BH
- * disabled, which means we can't call phylink_rx_clk_stop*().
- */
 static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vid)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
@@ -7171,12 +7163,14 @@ static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vi
 	if (be16_to_cpu(proto) == ETH_P_8021AD)
 		is_svlan = true;
 
+	phylink_rx_clk_stop_block(priv->phylink);
+
 	clear_bit(vid, priv->active_vlans);
 	num_svlans = priv->num_svlans - is_svlan;
 	ret = stmmac_vlan_update(priv, num_svlans);
 	if (ret) {
 		set_bit(vid, priv->active_vlans);
-		goto del_vlan_error;
+		goto error_phy_rx_clk_unblock;
 	}
 
 	if (priv->hw->num_vlan) {
@@ -7184,13 +7178,13 @@ static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vi
 		if (ret) {
 			set_bit(vid, priv->active_vlans);
 			stmmac_vlan_update(priv, priv->num_svlans);
-			goto del_vlan_error;
+			goto error_phy_rx_clk_unblock;
 		}
 	}
 
 	priv->num_svlans = num_svlans;
-
-del_vlan_error:
+error_phy_rx_clk_unblock:
+	phylink_rx_clk_stop_unblock(priv->phylink);
 	pm_runtime_put(priv->device);
 
 	return ret;
@@ -7201,10 +7195,12 @@ static void stmmac_vlan_restore(struct stmmac_priv *priv)
 	if (!(priv->dev->features & NETIF_F_VLAN_FEATURES))
 		return;
 
+	phylink_rx_clk_stop_block(priv->phylink);
 	if (priv->hw->num_vlan)
 		stmmac_restore_hw_vlan_rx_fltr(priv, priv->dev, priv->hw);
 
 	stmmac_vlan_update(priv, priv->num_svlans);
+	phylink_rx_clk_stop_unblock(priv->phylink);
 }
 
 static int stmmac_bpf(struct net_device *dev, struct netdev_bpf *bpf)

-- 
2.56.1

