Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192764;
	b=gPDoXs54xwwyKxKyd6bkLc/P7JLV0uI0RMIVNdLuydTSNDbjUifcbZZZxEH8iFsvELve
	 5MtNRXuoGhrHwi5UIoGDXJgFSl4P6toDz/byTDyM13oCMnUZ4lysbRYCJYKI+c2txNFWs
	 1sC8QiEl2xMsWu+pcqWGXlDsr7YEGwTZyHdte6w2rvosh+lr0zJwEJow6axAk1gd+enCz
	 NlwY7kIJP+97TArjJ715yTMTKAIKeYpAv0aJo42U78LH845pN36PIVwjKEv0Ef/T3MSIU
	 hgQTjXEc+lvc/omKyFv6dd4qQIM4xsUhi0F2le97EGHSNLJ8BHuyp184oJELz7M3uXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=gzGkg26BS0d72zw5D4m24g90spKiBbef99rz0VSAwx4=;
	b=yBH5Vj2HuoMwQWTR9/eBk8CXeq3n/dW4ri7uhfJisEXXjDuQ5I6ppWVSLfvQjeEOFqkl
	 jqHNUwh/V9e1VxJ8Qp+sLkRnk2flbykEKuVt0GFrXHgloFhdXsO2fwiwxgkIiY1xUjrTK
	 CYZbBuuS0tw1MFsYDCPbgXrHc+Ru+dXq43ABC56cGnPgCH09RfvSbvdDAlgRpJ2rqqY08
	 8H4PYYKCFJ/H/piz4Onifse/7053++/m/5PtUtmRjOlQAjtEVYpSxDYz4HMaD21jlPEnF
	 bEvaM79JgSNWpFm0A/Meqmqfs8u9DcoQfW2P/gQrR2H9AYZkmB0Vp10rYJkDjNWrEog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjiWa2Hq;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3181606A32A
	for <linux-sunxi@lists.linux.dev>; Wed,  2 Dec 2026 06:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3181606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjiWa2Hq
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-483d290f398so6524313fac.2
        for <linux-sunxi@lists.linux.dev>; Tue, 01 Dec 2026 22:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192762; x=1796797562; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gzGkg26BS0d72zw5D4m24g90spKiBbef99rz0VSAwx4=;
        b=ZjiWa2HqgK+oO5nI6ocOcuRu/O75ilpuu9e+9EtxPySdTdE9Bl5fFVbP/wKiyHHDDT
         MGZTX/jPNd+GHVWMBtn+VlFIv7LNUqnDWL/x23OdvGERQLF6s+N3HqZu18IuW+9WpVGQ
         EL4Aq3p2WfDEbqJn/ozzS+L4jJCCToZ8FEiglxgS0NawmfG7cbyO4CUSazECTecINl+Y
         13UwTFhMp4qVHXzrZLv/49VAT0aN6iRqQnUMDL73l0ensKxv+PcosspKb+97JZ9/5EFi
         tCijO12ZyxWVYrMV4+rG9wi+2SjUQCERn3IHxZe1VJmOvrXQW5N6nAelJ69J8vbx58fM
         hOIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192762; x=1796797562;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gzGkg26BS0d72zw5D4m24g90spKiBbef99rz0VSAwx4=;
        b=0mdBJURfC5wogpT8pqo9pcsfbzHCD9oLNIAxYYY6V87yJl/kMeeVe/7DMZ7pwpJp6b
         DSsMh8fkqnG40rbp1hSoRHSb3MAMRhp2FpArz7KW4iJMMMoV2L8ntg13kTdGcqOctc76
         qhjwlXPFz3sBpK+hJV92nkdz7S3JkoxCK9i6R2hLYUNkx6EFf7L+pMnHwGBy808EJRDD
         yYwp1ztsfb6pokhpu/2VYsoDsDPQIVhKX5jtPKrWytkgTv5i1eRJvuHTHo5e7rxXke7v
         BkuIT4COjIUsyLwmsnmFY/wwJoH96yDx7RdZyJNTJCi3iiEPrjlm+3SQ2mYoFjXey6vh
         w9qA==
X-Forwarded-Encrypted: i=1; AL+hErGT3BTtI/tSFY2NLPPbhxqbdgU4eyhfmqZLkVzMpvdHYjURjKIIp4VlCm9bgDdao6k26s2U772s8qee2g==@lists.linux.dev
X-Gm-Message-State: APuU4Z/3wOGK1+8TvqjDE/29n3njRJjjGCqNv1FRTPwpxt3sOBgygKtv
	TcN/Vmw3PM4+LqZURL9ahW7jWu1ls3XT3FjXjFyjsEgaXwGt/2pFJFwP
X-Gm-Gg: AZFdTZfwM/lLC0tiiHT4OfY+pw9vgB9sYqhdR3tLk2WP+DQfFe9r5V5XaCe3BTWwVvo
	fSCZQU7UmI4rywghd7DzF8bimBQqiInmub60mnU8dxY2/1hK0GkRQPvsXlxo8YES7JurgeCLL/7
	XlpD8hfAM52SJol5X0nQ8eK/OuSPoJY+QpX6TqCm0KB+hqEJjNYLSC1ad5RAx+Ghj57ns2odRr2
	BG4uqMdC7dBxCTA0CgGZ1IAtrpofMZ+CWwqpFRTHIWZJXrl+6yT2h3TUwwPfPagaptZeF+5g52W
	s26+mGwxdgoh+9Jfxc8pUWVu9S9mQy4In6hGanv8/56WTcUFuexfW+z47jF0flZCJRAZN/RVJ81
	gfnIi/pSUU1msoYDiD+ZqkNpIUZe2NwOXLDsyOFEldXN9YcoevhmUrNJdB0K33ObctnsYzEzvoS
	+k7Bh3w+EzCEKNqCw/uOuICwIy4tbUiPVisyTObqgNZJyu/nXyPb9Gid/AXt1gz3amgd2YX2BNe
	mPRAydOZ2CO+A5z8fi4VxZWtqseXipB7bYwTzGFWXOHAyVipCyxhtAFlRkHj6D/dbYBytpTHsTI
	7RreLfthD9BDTo8BKr8HKG2Ep12sKnNfwT+2HEKQlPB/Rhd2Ph1a1/PcyRQyIMsOGAXHbG2WFHH
	EikdzFmlmcdGbbe9bYWwdF6WIwfEcsQrPcKCelHnkqWnlXTFU85kVk6nN4PeeaNIfRqLd5p6DB7
	npPIgqNAoxK/W760iG/QvhkwXBy4CeZ0yuWKpLEsqKwO3yLuJtXQeiLQ==
X-Received: by 2002:a05:6871:e498:b0:494:21ea:9805 with SMTP id 586e51a60fabf-4bc83c544f2mr38750390fac.32.1796192762604;
        Tue, 01 Dec 2026 22:26:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d766sm33499846fac.2.2026.12.01.22.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:26:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v3 0/4] net: stmmac: support ethtool rx-all on
 sun8i
Date: Tue, 01 Dec 2026 23:25:41 -0700
Message-Id: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XPwW7DIAwG4FeJOI/JmAWynvYe0w6GOC1TmmxAo
 0xV3n1e1kMv0yQEsoy/H66qcE5c1KG5qsxLKmmepLAPjYonmo6sUy+1QkBnDKIul3BOVY6pSzq
 vNI56MRqdczEOSICgZPYj85DW3X1VE1c98VrV229HiHeO9Ye93c38eZHoehsIVFjH+SxBhwaos
 54scNuGwIQ0BDBxgGA5QjS9757JW+p3/ZRKnfPX/p3F7Ng/L5cF2oEXxnuMrXs5nimNjxK/iwv
 eK+1fCory1DPYIcje+Xtl27Zv4my9L2gBAAA=
X-Change-ID: 20261122-submit-sun8i-rxall-v1-2666ccf2a020
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

On H616 the PHY can count a bad-FCS frame even when it does not appear
in a packet capture. Enabling rx-all lets a capture see the complete
errored frames the MAC can forward. On this hardware, a 64-byte frame
with a bad FCS reaches DMA, but a 63-byte one does not, even with runt
forwarding enabled. Both lengths include the FCS.

The sun8i RX checksum-delivery fix previously posted for net [0] is
carried as patch 1 here, superseding that standalone submission. The
remaining patches add common stmmac RXALL handling and enable it for
sun8i. The fix and feature were split into net and net-next submissions
following Maxime's review [1], but the posted fix cannot apply as a
prerequisite on current net-next, as reported for v2 [2].

[0] https://lore.kernel.org/r/20261125-submit-sun8i-rx-features-v1-v3-1-79273f18a028@gmail.com/
[1] https://lore.kernel.org/r/a91278be-9c14-4769-81f1-38497c38c47b@bootlin.com/
[2] https://lore.kernel.org/r/willemb.218976a7774bf@google.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v3:
- Carry the checksum-delivery fix as patch 1 against net-next, superseding
  its separate net submission and removing the external prerequisite.
- Rebase onto net-next at 0a837a30e55b, following Willem's review.
- Link to v2: https://patch.msgid.link/20261125-submit-sun8i-rxall-v1-v2-0-4de03fbde087@gmail.com

Changes in v2:
- Drop the RX_CTL1 lock and leave DMA start, stop and mode setup unchanged.
- Align the EMAC_RX_MD definition in a separate patch, as Andrew requested.
- Apply rx-all alongside the other receive filters, independently of RX checksum reporting.
- Link to v1: https://patch.msgid.link/20261122-submit-sun8i-rxall-v1-v1-0-607789772c56@gmail.com

---
James Hilliard (4):
      net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
      net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
      net: stmmac: add common RXALL handling
      net: stmmac: dwmac-sun8i: support ethtool rx-all

 drivers/net/ethernet/stmicro/stmmac/common.h      |   4 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 115 +++++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.h        |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c |  59 +++++++----
 4 files changed, 150 insertions(+), 32 deletions(-)
---
base-commit: 0a837a30e55bbea2afb01cf0b3ec0c1d789a73ad
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

