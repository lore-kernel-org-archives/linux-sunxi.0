Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672144;
	b=0Wd6LCH2TO9UKkYcyolIg0AY3HX3Y9EH++1Mnd85DGihoL16fqLMvpJqEvKHN5c4Rxj5
	 oFgKeI8bV3HUv3cLsMgTF9ll4Zlz1q0u4eS8tPlkISQVbLVSA4fdNSHpNvER+J1bfWR/U
	 VFh9cXCqFUPCO5WpC/bksvzL5WBSM3TDpuFdRbrnyx5qJieT7K+Rz8ZRzXow8EbHXBCGi
	 p3LDilWX87JgT4ZyJqYqF7Q5uW7tU0YQIUc5N6Vj3MEOV4GvTHWnfQTvMXj+bFFHZnqWh
	 tpjJVWiWZl8PHa6joWibOeTSyRgrdv7b0Zp6LeXnk+3xhir8mqZgRvCz4RZGMUIbc7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=lqfQxmInWk/8FTHgme3jvXsSvY341Fvxj+RrTDoWmdk=;
	b=2FvMIomUNg5CsPalMswJ2NFqYNnfTRMqqY5BcNsUCjqoSohQjW4LT7eye/1V6DO2tCJc
	 VRQvOIUWrkeDjxsx8UCw5YTpwVST/Ncu3YHxuO+pfH+lbA0Qos186G17tcLtqblwI50G7
	 o4+FZsJ+OmOwqArboBgh0VM2odyxTu0ew6wnJeO5/yHC0MJePYaZ20NZWZ1ZxlSEj8xKy
	 ZTKR+GAT8pcTMslx0ccXJeFtHJ5I+khG/otjf1ecFweGDcvTtmPnZ9sfL+vSdYHLFFHWP
	 HWmcSlv9xELIlysDCDgbmSzdNFxfB/aVD9lodPfmF5GVVfUeC7KojlV5pRzQOMi8byg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLKyGTsx;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A036606A32D
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 19:35:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A036606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLKyGTsx
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-70b875f6f1fso3244569eaf.2
        for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 11:35:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672143; x=1797276943; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lqfQxmInWk/8FTHgme3jvXsSvY341Fvxj+RrTDoWmdk=;
        b=hLKyGTsxCSB8EFHDz1wsC0zY3IZy9FhciZr/tRPrXx9m5m0vTu1BNSVXCfJSjLoEAr
         mkB++ogE6e4TRm10YSOS5o+0HAgyb6CWAAadY9YU0ed01ug/fVaoGPqMW/tqx9k9b1PN
         tmXJQoYS3eCJ0plpsRZ5XEVVstkYwoZfnOUX9pqJidYpUQq44sX113UxMh+WUget5FiD
         VXC07If95ZzQWnChogDxJ82sh9GtjtCdBugKFP7jScT/1C7XXb5ZsChc1WHePK1SF0Eu
         xb1zPcdcmraKWjncxXa14omcxm5VDuTn6Fh00eyA1ccujsP7kbicg+s1ziCqFZOKilpA
         KURw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672143; x=1797276943;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lqfQxmInWk/8FTHgme3jvXsSvY341Fvxj+RrTDoWmdk=;
        b=Sezxg4jI4o+Gw5QVQLi7y6pAoTk191h9UKSj7SB5Un+NundHhAwN5CcO009AbPFIyc
         hZVn876R2cE8ANa0qghG6I1lOkNdEzQoOy5YhBSimP3rx8iQWBomQ2PVbn3AmAC4YPlH
         ok2HxyhRmHqmumjY1dyBlmJ9w7olIr9PJ265AKhyW0jUKg/bMZlA1M669z0d41bZpWWz
         04/ks6gMphJkD6Rvnkix22yRylIdLrRAV8vEriF+612kBksrGyUc2JCNA9GOT3l1lw7o
         lxivk1GU0gv4t2ukCX8S8Y1TbtJuSR1pPRdtud5JCb24RJw5aPhV8xDxd1/LxRV8+Q+S
         qC6w==
X-Forwarded-Encrypted: i=1; AL+hErEvyx4YbBqQUvbwOnVcTr5ys5+Nfvk2HT6Yeq2Ye0XLFPFByX1MO31FALXDVmhq7da9fLgWgQaxz7dJpQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9QsmQnZvNNNEFp2dqr805gm5sEBubGOrgCxZWXea2Tdii1dXei
	dUXWl1blvl364TAknhlMNr2kpUa6+F+a9YyJBEEye84p0vT0Z0D3UrKW
X-Gm-Gg: AZFdTZdh031qzhR2SDUCwsulFNWly1K/SkKEPHjX7IGij96ou+109xMqf7dCYyQctCr
	dzruHoRhFMtpwvU8Q324rDPNBH3g2qkF0aitV0YKoTb0BEeadDwS14lf/+LqKiLVmR273XhO71u
	2/cK/kyozUNw9MnlLvFYIkXyQctCu+v+szYuWS7aLhs4cspuHEMuI3hhusYUNYdvZCnqZHKQZDn
	XQj/+XDje13LPKD29VuSAeNZZWhK/pHm5ZbpCb7Bkgwo/g2kda4QY0UJ8y4N1lGy+KuF21SEvlB
	ORpsCin1KpC1L8xWfEEKFN6zUwh1Ll8IV9fwNJrYiA1VFJGeOuGLPMbtDPdGzhMrkFT21UgFtpm
	J6aa6Rg+uubMTzHD5KRfxw0d46eZZIGycaxtqAacxW4IMt5tiD8RDVtG1kHU/m+n7MUcABgZ6X+
	GLqxxHLHKOY/xRvWM34EmnnBOTQG/uHnT537oGY6zLWrVvWGqe0+s//xjaWJbXo6tA3QzNJZLLE
	x6tQTvUUR+FqWNoqbWatx4+Wgsonx3NYXK3y0LgwB2ZnEjK5adJYHIH23/n9E4LMNm7lzpgJTen
	rIQ+TF0/BhFdLK7YsG11TdtcV+hAp59GF8cSbbNSHB/CTVJxrEvCZ5M5RqpMzoZLd+LERNZUoF+
	p0OTjSfQadvI4lcRRSJ0dFmPIS6YLnX9he+W3FRpcyCg3o+fYIE6FpgnXIBTbGeeSW0Yn/x+TzD
	pZOsYthWCIvL3QmR1IiTYRYlV8qzzQg9FGhhgnq6TfrV5Dy6cSeAma2Gk=
X-Received: by 2002:a05:6820:1611:b0:6f8:2346:cd8e with SMTP id 006d021491bc7-71bf20a9580mr9434484eaf.80.1796672143000;
        Mon, 07 Dec 2026 11:35:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm11858944a34.16.2026.12.07.11.35.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:35:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 12:35:37 -0700
Subject: [PATCH net v6] net: stmmac: preserve RX checksum capability when
 offload is disabled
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
Message-Id: <20261207-submit-stmmac-rx-checksum-capability-v1-v6-1-92458d03b9c9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XSzW4CIRAH8FcxnEsDLF/TU9+j6QHYQWm7ahfca
 Izv3nHtYeNJEy7A5PcnM5xZxbFgZW+rMxtxKrXstrSxLyuWNmG7Rl562jMllJVSGl4PcSiN1zY
 MIfHxyNMG03c9DDyFfYjlp7QTnyTHbK02znsAxUjbj5jLcU76YFts7PN2SN4XpnbNuJZtSm278
 TS/Z5Jz8dPRtCg/KJtDZz1EfF8Pofy8pt0wp05q6brHXUWuMJBBA6TO23u3W7hKPO521/cCytx
 7kzsv7l29dNXjriY3OkUdyMqC6e9ds3Sf6K8h18QoA6BKEdLSvdzGOuLvgT5T+x94DBU53ZNPn
 8to4XUPoLVy6JNzfeiFDSBs9kZGnaQz1GDCLn+1MVUqoQIAAA==
X-Change-ID: 20261115-submit-stmmac-rx-checksum-capability-v1-ef6645788992
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Giuseppe CAVALLARO <peppe.cavallaro@st.com>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The GMAC, GMAC4 and XGMAC rx_ipc callbacks return whether checksum offload
is enabled after programming the requested state. A zero return is
therefore expected when hw->rx_csum is zero.

stmmac_hw_setup() treats every zero return as a lack of hardware support
and clears plat->rx_coe. Disabling RX checksum offload with ethtool and
then reopening the interface loses the saved capability. Subsequent
attempts to enable offload are rejected by stmmac_fix_features(), which
uses plat->rx_coe to filter NETIF_F_RXCSUM.

Only clear the capability if offload was requested but could not be
enabled. Keep calling rx_ipc when offload is disabled so that the hardware
is still programmed with the requested state.

Found while investigating RX checksum offload behavior on H616. Maxime
Chevallier reproduced the capability loss on AgileX5, CycloneV and
STM32MP1 and verified that this change fixes it.

Fixes: d2afb5bdffde3 ("stmmac: fix the rx csum feature")
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v6:
- Restore the v2 one-line fix, following Maxime's review.
- Split live-enable failure handling into a separate net-next patch.
- Remove the Sun8i prerequisite; the fix applies to net on its own.
- Link to v5: https://patch.msgid.link/20261125-submit-stmmac-rx-checksum-capability-v1-v5-1-5bb1a9e2cb9c@gmail.com

Changes in v5:
- Base on posted Sun8i checksum-delivery v3 and retain its always-on
  checker while adding the callback's enable argument.
- Apply unrelated features in the same request when a live RX checksum
  enable fails; report the active mask to ethtool.
- Recheck a previously failed checker before RX starts. Recalculate
  features only when the checker's availability changes.
- When merging the RXALL series mentioned below, apply RXALL alongside
  VLAN stripping even if RXCSUM is refused.
- Link to v4: https://patch.msgid.link/20261122-submit-stmmac-rx-checksum-capability-v1-v4-1-b729bef2695d@gmail.com

IPC readback confirms the register state, not whether frames already in
the FIFO or ring were checked. The live NAPI and FIFO transition is
unchanged.

Changes in v4:
- Repeat feature negotiation after a reset-time RX checksum retry fails,
  so RXCSUM is masked before unrelated requested features are applied.
- Link to v3: https://patch.msgid.link/20261120-submit-stmmac-rx-checksum-capability-v1-v3-1-e9e1fd85f380@gmail.com

The sun8i checksum-delivery fix for net [0] renames the RX IPC callback.
When merging, keep its new name and body, and add the bool enable
argument from this patch. The RXALL series for net-next [1] also changes
stmmac_set_features(); apply the RXALL setting after the RX checksum
change succeeds.

[0] https://lore.kernel.org/r/20261122-submit-sun8i-rx-features-v1-v2-1-24a2564f6edf@gmail.com/
[1] https://lore.kernel.org/r/20261122-submit-sun8i-rxall-v1-v1-0-607789772c56@gmail.com/

Changes in v3:
- Check a live enable before reporting hardware-verified checksums;
  defer requests made while down to hardware setup.
- Keep a failed enable from blocking unrelated feature changes and
  recheck the saved request before RX starts on open and resume.
- Pass the requested state directly to the MAC and document the
  callback's return value.
- Link to v2: https://patch.msgid.link/20261117-submit-stmmac-rx-checksum-capability-v1-v2-1-059f9499c386@gmail.com

Changes in v2:
- Correct the Fixes tag to reference the mainline commit.
- Add Maxime Chevallier's Reviewed-by and Tested-by tags.
- Include the discovery and hardware confirmation context.
- Link to v1: https://patch.msgid.link/20261115-submit-stmmac-rx-checksum-capability-v1-v1-1-ea26fa3689be@gmail.com
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 39a65e9753ab..3a74f8d16b25 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3738,7 +3738,7 @@ static int stmmac_hw_setup(struct net_device *dev)
 	stmmac_safety_feat_configuration(priv);
 
 	ret = stmmac_rx_ipc(priv, priv->hw);
-	if (!ret) {
+	if (priv->hw->rx_csum && !ret) {
 		netdev_warn(priv->dev, "RX IPC Checksum Offload disabled\n");
 		priv->plat->rx_coe = STMMAC_RX_COE_NONE;
 		priv->hw->rx_csum = 0;

---
base-commit: 654084d994427e8c77dad06a906f851b4c1759c3
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git main
change-id: 20261115-submit-stmmac-rx-checksum-capability-v1-ef6645788992

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

