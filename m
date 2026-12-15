Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331583;
	b=pNZ9CC5WCjqDXJ5kQt7XGp0LCx6PCxAyPOWX1Z11TA0Ft7Dllj3wF3lcgcsHvRAm57Q+
	 BdX4BnKfBIc6lJs8BUG03Lz4P58zPZ26ynXA7BkWKZrxc0naKkBn6TVfVCCZeihCi/u4u
	 69Wd93uoV/FsK74Cq0mhCC16N2pOVMR2Yu4yplfh0eOu01rXmkWZV+eOowKWiciEpNNxU
	 LJ4PS/sbFbY5l3MCeHhG5Oe6Om0vLmf3WGRSY259ozzLSkgtdlMS24OC9zxj7/e1554f6
	 yJmgcPFWxG9s6C3jaDS+2ogzGpykz0u7iBHKAwxbMadoY9UUrs09cgYokrRonUHogQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cNU1tKorxlS1Yxu0SwiiaqeL9W9UjjvQYKiLtuyiyCM=;
	b=R5ValB5XdIZM4zIHhb1/K9Rjy/m+hIv4/43Xy5fTtsKxQVuWoPR2hvrHeKZgKQsGBtKU
	 iS3aKf9q47M8rTRRbpi1jIIvjcP8GbHzCnvNG46NeG6VCngX8ALe+nKWbHafJxcgZU53E
	 IJIxc3xmtdsidzP9cZNg4BEFxXIdh1vYe6g1WuKxpZABKJtG0QWSVxPsqqKBJCTz2m0Jg
	 rqQn8UA6qs8WgClajGq1QjlmDbiR4Z5/OGzCd8lnUVFwS7mJnKV2NpfGYcbWJD70XH7LP
	 s8atiD8PiSOPPqLj8fukIiLpwWQcLDXxzDtck7g/6wViivbWfsZAvVD7zQdNd5Z8tGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wwrcjy8b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J+G3CmP0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669FD606A32C
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 10:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 669FD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wwrcjy8b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J+G3CmP0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9DvcX2763120
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 10:46:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cNU1tKorxlS1Yxu0SwiiaqeL9W9UjjvQYKiLtuyiyCM=; b=Wwrcjy8bd5A4aMIt
	fs9vBWWrGu8lja6+iRdRy0Ps414jh9hk5g7DGK8xcT4HFZp1UN2l5SXyUszPVgZp
	UPGZ6i7pDJXx0mHqZa2kbBZNQQ03IO3aDwka26XN2LWqhiagvMffqGJtQvJn1ekh
	xLoZZFDQlfXTpqYJ+ZGRwT3hXyeCpH0GWELcmUE6GEhiDmTbIRpuTCzVEyyQOGiP
	X4alfzeBrIemDzRcSxGmOk5zyrpv7pE8hIH3yl8hMz00mW5RZgBPB6Cf4Nj81r+Z
	ykjpbI27DdiSwBe60I3Hvvj+obVDcS2f7c5o6p9/UTDeHCGOM02+Lspp/+llmf6D
	GM1Clg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5saw24-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 10:46:22 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53661e036a2so9404441cf.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 02:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331581; x=1797936381; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cNU1tKorxlS1Yxu0SwiiaqeL9W9UjjvQYKiLtuyiyCM=;
        b=J+G3CmP0j3OhGk+hLhZ3r1jGROPQYQ9i2EBiggUaCofnrBiTs+qdC22nCoXAr8iDz5
         HnnduZIDsvhPX5wj9MOHj16tCJxstmroYO9IwcjPMqoHHy1JproUtoy6HB4HS/aL1VdL
         aSjCoEqYb9g7BXgkC6tRVCIprEC+iaCtcJrcK6/XhiYZOaDoPfMY3notmJjY6XJWATjc
         Dgm/cd09QuD9yz/475gwIDybti6xhQ4gGdWgUfo4Fn6VaWJAgOpdsnzkJR8yk0QnrKhQ
         mo/l+1zsvOOSGWQWDQM7yYQKNzvUn0MwcMoT6+OlLuOvxNjieHCXWhsvqhg425qhkcYc
         Mshw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331581; x=1797936381;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cNU1tKorxlS1Yxu0SwiiaqeL9W9UjjvQYKiLtuyiyCM=;
        b=zmQyifQDkkb1LDE/V5rpmSBPCtBbtTIckOaM3DtcnG+vUE1yQ6c999vgzSHm4IUH19
         5/zxY3oKRF20DUUszN8NEWMoJzY/byN5OEJfAb0ZVmZm4VAzSJCuU/ZyrL/9dQNokqXS
         bCjof6GG4xbkWZ2wBL+/cUJHIlAMzLXqK7jOaxX6S7LaEX/LHTnpLfvhvGNSU+j1nk1r
         D0LN5BJjoz0PykIQu8YApcTYB0HV7OML8TNY/Z7S7MlSxlg2c04nfF69MBvxQzICTNzD
         J4dYv7ITOvJY2MTPJIH160i/R3WSAq9bPJf/uUlMZKq2iq2useSpsB61aMGzyQuGs3R3
         le3g==
X-Forwarded-Encrypted: i=1; AL+hErF6pJX8plQh4UnXX57O9r4s4iLTDguGmh+K0zdE9p0hINh3843AKmJLo76vUviam/3db18KhpiOaNWrsg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+G37SrR6vr/EpptAUtYMSFi+vi3f6P35uW89vfh3WwiKUDQRmV
	g+xejk9ElrAmoXMlolKF1qAd3w6VjZ1CbgN81hqBOXW4Mq6czSxJqY9FUhzTPAd5J61OcbxXeNv
	HHK5e//vTIZF+lujbzyRwpRKHN1sQHlgQZsVeOuvbr9p52VDCDimtL/kvB6bYc+Vp1Q==
X-Gm-Gg: AZFdTZdlu4DKoBAh+q6pEyP7ELvcUHqAmlXNuztDXcyzKtgJTnYZnVLUgagqvvIsZzs
	Tw/mCSwa0DTsaVbtux0jUUTrfcf/fpUZHnHwNBV+YLYflfvX5X0WWJLycYYC31Wf3VUcZ3jzNQz
	NiutyJaA1KXNhhD6ZQNAOGPwgx4u77oX/xkZ7H5j7SoqrmwgD8OjxECRd54u79ksXvFO4HIQPhz
	OKF5OoJaKInuQoNxA3evRIURkqLsM6sZaBXNJ4Aq4rszi3hpzh6kEV03Pu50Lv+MrBDneIy4DcZ
	B3OsEo5xFSVua0FsnbpduUuSDj4ODE9HQ07oo/sd6TAf8HOEgCwihSwHg0eGm/8tVcUW3fzKWpS
	OYEC/5HeWRGF0oFsQ39ozk/qqxaPzQVJABcsB8Gr/94cG4bxsU4dtgA/UJYqFxZlA7GI5gFlfr+
	U=
X-Received: by 2002:ac8:5f0b:0:b0:53f:8b6e:5380 with SMTP id d75a77b69052e-5602fe0f227mr40043271cf.62.1797331581230;
        Tue, 15 Dec 2026 02:46:21 -0800 (PST)
X-Received: by 2002:ac8:5f0b:0:b0:53f:8b6e:5380 with SMTP id d75a77b69052e-5602fe0f227mr40042641cf.62.1797331580594;
        Tue, 15 Dec 2026 02:46:20 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm63112065e9.14.2026.12.15.02.46.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:46:19 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:46:03 +0100
Subject: [PATCH net-next v3 3/3] net: stmmac: keep RXC running while
 accessing VLAN registers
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
Message-Id: <20261215-stmmac-rxc-clock-fix-p0-v3-3-1abd8c0394ad@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX4iaN5IsLTO7q
 jfn1KTYVoapwFJM1pQ8qQnCH9XpOPz81p0ugoJDqL+AWLIOIN2SlDFGhKKugdKz62ONvCteS6JQ
 ADZevc8nWbZVSQNQVPqOMbgbMOivo9o=
X-Proofpoint-GUID: dDRsvwFsGmHm4hqXDuXg4LuXUJ6G4hlA
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b211a7e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=tbja9Ao7gvFCYPBMrzIA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: dDRsvwFsGmHm4hqXDuXg4LuXUJ6G4hlA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX77LbGfhAHMJo
 7Pr0fRQip/3dYlHWTm8sL1SrpbsHGpNpB8AP1tyM4cVKDWtH5odb8jy0f64D6Ce2UbkUUb9N4jm
 +U7rrecY3YUABU3l3SzILhtnReaVef0wJ5umUsptQQ+/KZFqzxSYkrlrxJYk8a3E+J08zAt7M1o
 0jpwLldLq77u4eh2TsIqhRdy6dDtkSD59V/IAyDSR3P7y+s67hsQMu+YUcsjOM9fN9zvcCAWlwZ
 ubl8FQnEarKxFbCdzQbMoIIHN4RMqZr1bOfpnd/zJ96+cUw7ulWELgbPprVfD/YK3/FMgp02XTO
 B9Z/z6ENqC1Og0/lGEnLAUNzc8tTRxJdSzg+o7wJLP4nnlZJ3y8JVG+9CUYFO1HjCoGoOSeslxO
 X81a8Pl/roZi4I9kUZPy2c9AKzra4OTmRgMw4NWCeMPJCnI+838IlaSH0EoS9YYZ8uJd5uV9+Hx
 VlVdmYgkGkVAcoQc9sA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042

The DesignWare MAC needs the receive clock to be running when the VLAN
filter registers (MAC_VLAN_Tag_Filter, MAC_VLAN_Hash_Table and
MAC_VLAN_Tag) are accessed. If the PHY stops RXC during EEE LPI, a VLAN
add or delete issued at that point can time out and leave the hardware
filter out of sync with the software VLAN state.

This is currently worked around by commit c171e679ee66 ("net: stmmac:
Disable EEE RX clock stop when VLAN is enabled"), which disables EEE RX
clock stop whenever VLAN features are present. That keeps the receive
clock running, but it also prevents EEE from saving power on links with
VLAN enabled. We want to remove that workaround and instead keep RXC
running only for the register accesses that need it.

That commit states that VLAN add/delete may be invoked with bottom halves
disabled. On the current tree this is not the case: ndo_vlan_rx_add_vid()
and ndo_vlan_rx_kill_vid() are only reached via vlan_vid_add()/
vlan_vid_del() and the NETDEV_{C,S}VLAN_FILTER_{PUSH,DROP}_INFO
notifiers, all of which run in process context under RTNL (vlan_vid_add()
and vlan_vid_del() assert it), and the stmmac callbacks already call
pm_runtime_resume_and_get(), which may sleep. The PHY RXC clock-stop can
therefore be blocked there with phylink_rx_clk_stop_block()/unblock().

Block clock-stop around the VLAN hash update, the per-VID filter
programming in stmmac_vlan_rx_add_vid()/kill_vid() and the restore done
from open/resume. Also hold a single block across the whole
stmmac_hw_setup() so that its VLAN, RX parser and RSS register writes are
covered, instead of the two narrow windows around the DMA reset and the
VLAN mode setup, and route its error paths through a single unblock
label.

The VLAN workaround in stmmac_phylink_setup() is still in place, so with
CONFIG_VLAN_8021Q enabled the new guards have no effect on the PHY yet.
With CONFIG_VLAN_8021Q disabled the workaround never triggers, because
the VLAN features are not set, and EEE RX clock stop is enabled on
platforms without STMMAC_FLAG_RX_CLK_RUNS_IN_LPI. There, the VLAN guards
are still no-ops: the add/kill callbacks are not reached and
stmmac_vlan_restore() returns early. Widening the stmmac_hw_setup()
window does change behaviour, though. RXC is now kept running for the
whole hardware setup, including core init, MTL/RSS, RX parser, MMC and
TSO/SPH/TBS setup, instead of only around the DMA reset and the VLAN
mode setup, and the PHY clock-stop setting is toggled once per setup
instead of twice.

The workaround can be removed once the remaining RXC-sensitive paths
(e.g. stmmac_set_rxfh() and tc_config_knode()) are guarded as well.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 39 +++++++++++------------
 1 file changed, 18 insertions(+), 21 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 38d34d6d47d8..951ff618d1a9 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3771,15 +3771,13 @@ static int stmmac_hw_setup(struct net_device *dev)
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
@@ -3792,7 +3790,7 @@ static int stmmac_hw_setup(struct net_device *dev)
 		ret = stmmac_rxp_config(priv, priv->hw->pcsr, priv->tc_entries,
 					priv->tc_entries_max);
 		if (ret)
-			return ret;
+			goto clk_unblock;
 	}
 
 	/* Initialize Safety Features */
@@ -3862,12 +3860,11 @@ static int stmmac_hw_setup(struct net_device *dev)
 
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
@@ -7103,9 +7100,6 @@ static int stmmac_vlan_update(struct stmmac_priv *priv, bool is_svlan)
 	return stmmac_update_vlan_hash(priv, priv->hw, hash, is_svlan);
 }
 
-/* FIXME: This may need RXC to be running, but it may be called with BH
- * disabled, which means we can't call phylink_rx_clk_stop*().
- */
 static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
@@ -7120,12 +7114,14 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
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
@@ -7133,21 +7129,18 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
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
@@ -7162,12 +7155,14 @@ static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vi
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
@@ -7175,13 +7170,13 @@ static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vi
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
@@ -7192,10 +7187,12 @@ static void stmmac_vlan_restore(struct stmmac_priv *priv)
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

