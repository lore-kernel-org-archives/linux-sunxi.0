Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351877;
	b=Z1LEa/Sv2hfEreQZWfWFNMHYrJZeRz9deOjFIQTwZBOmZpAPz0ch18raXWetAg+rracw
	 o/rgQwHqHCdg/ITjakN17SqWgHPZWgDrpqCyRoMd7fPX+HHWWeenS01FD0q/LZCHIB9XM
	 Qa3HP+rz8dpFnuvytQO0TW6GR1YXx9fRcHwi9sxutYlnS39iFcsGnV2IlV8jwmdioT7p6
	 TmcxJVRtkuH98Vj4FZSuqwK32hdoQL6C5l4hNE1KzY7MVUl5XaJrYiXN164MCK2y9C/Nb
	 Ad44PvkGYB57oDHnbWH/s+5z7BjTgvsQsmGq9yc0um3bF3CRttUbM0gGBS8teIq2w+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KZ168Z4UQYB0S5tMoGtobWPahXm42E3kmwK4uvGXGV8=;
	b=bM/sqWMPYwrBLaU2rlQUY9WYKQQYiiB0fTxy9ftSNdXss+stQRvV2PQg4ljb8BmkRTyK
	 l0UKb+j/UsfLHpxtR9+LnEgoZqswjg4gjNuOUXvjzJvZHMwSDimtiJN+RwFm2uxvqloNd
	 tXp1xmB7mERES8BDizyUHdEpxmEXhhksGMP+nD5fWk/N0N9o/8pIjEs6KlNsNAIoF8AN0
	 prf/IoeZMPdLK10J83HxmgBb87ZSibULlBx3bEfBDbRzKFLbpp8y2qriBhbm14s8eUnRv
	 FGsiYiks3DWkaTzVtGPH/2L0YHCO7SWUOcG0xYdt4D7Pb9jxN1e7892nG7MaCt08Uyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhwJo4ni;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44C0606A32D
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 02:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B44C0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhwJo4ni
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8451a619da7so362019a34.1
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 18:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351876; x=1796956676; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KZ168Z4UQYB0S5tMoGtobWPahXm42E3kmwK4uvGXGV8=;
        b=uhwJo4niXYG7CIT1y7aqS9qm+WVCaHPR0kBIhTgGlmzYe/Rt+klzZRDSrZcUWPgWTh
         fA0WbkxFFekM2pGqT4Izt2dc6HaesaiBTAbRQTTv+RRbDp5LspHtXcWjnRc5xaDiyj+u
         HHR93+gq68lviLMiKXBaw7+suWsChTQJBFuD+cKP826Dm2g4izJ4UrJGSKaDV/2bgrSf
         TezYEhNKENObuqoklABVcs8bW3TU0Rd139P3px8Zt4Ecgl3KyozHeT8EP1816w9a9Twp
         bNkSec871lUNwZqWuemeAZaBk/kgcdRud6vE0isVbNZk2CC9XOeRHjJTUA59A4zvUlDk
         btYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351876; x=1796956676;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KZ168Z4UQYB0S5tMoGtobWPahXm42E3kmwK4uvGXGV8=;
        b=tXvq9gOeBgBxodtF3NrcQEDkV9QM3gGtlbS+BUOCDNjfkinRf3ppHyVc02g1uFr4Tb
         YopJ4vKjg0LidbSQrhKrW1HC+Jd2kcOKStkc8/whGQ29Cys2Xkdo2tm4d/WcL76kym7j
         55E01avLyrt0UrJgmyQF3vR2YB9QeyHTr5DxQQs1Z+od18KN2YmgkWcZPRdAhfITYPqe
         09UFHzeWUSO/mb/U8znWbwazIeFhck7Azial//GotkzDYURSib5RJpGBTdQ/S/6dwXTF
         erUj6QGb4xdd7K0LpHbt5zSeovHkgafCah69/Ap4e8+epsFCrBOwpi1gtmJ0G6UUm2i2
         vJGw==
X-Forwarded-Encrypted: i=1; AL+hErHE3nCe6UtInnGDfN7Hz+iOmytx9NzwnW0wVDk0Qpot7yPJ+/zFs0TKwdQ+bnfTVGrDXbGarUUqd1CX6A==@lists.linux.dev
X-Gm-Message-State: APuU4Z8ePLbtTPMFiZIMUdZPeChc4mPX1kvbZY4pgEBByvg4i9NWY3jF
	e7Nckjq5WkvJRONu6Iyv4WZV9Nt+sTYqusCDTllReSOzIpFalq/bb/IT
X-Gm-Gg: AZFdTZeSx9CqzT341RG3yRbzjdahshaZj/+Mcce+C6HjiHi1FP9SyN9j4D/cmDd2sOL
	VLog/9yIMfJWMFOfeXb4bSA8hFiW+gAOY25/LZsen/DrJGossTKpL0in3oKhSSMExK9Kis6i6+h
	kWfX8faor6WGP5+QbSmpDKQdC0+T1FzZcZfd9H/b1qGu9RLtWpACkKloWdBQ/FX0hwpl/kckasB
	HyLodTRoXC4uSEKGfbevCzNjJqcyKNn72BQF3iy+xf+8SxlF2LTJDJAv6nnfdG3TUU9s09LzawK
	thLEMd4ctePyud6tVDMRkyJz1sAk2SEeUu6/8qqHrwPgq5QL0gHd2dtXy8SzhLoRJZ+wS9NqZUT
	+0TLQL9r0oA/u+soIlZhCoTRgWlktJQGGapVjQvoo6OVa5fVm3TcEfc2XUVGB0shRndvHJqYYF+
	pzYXnkfuPIIkf2il+YeicJx2ylMRUOfjhmftH1BhvIGxGsIJa7l2XcqEPxvSVgKQGKEoJH1ZaSH
	PgCqFHqlRcJe349B8OoS/q0wfe+URDoNPffXqikxZhl0znARMqKC2fhFBwX5WVLOBPDfeq90p/e
	N4UTTEHg8Y+MSG16JovXW+PPlWrUfSKOaKX8J122qR6kqCJ5lry3c2trPaRJZP2+3BdaU659QVd
	VR2EuVZ0jeRuadbnolPlX7Jq/vSlmKvJEnuY3VH/bDuO6S4DkO+Jl916i57cY+QncIdsMOuECAf
	FMZNE8zVopAFhyJCCVNxTbQiNqvXRa4+PrhZQTSQQbtpH8EXH/NoHmFbA=
X-Received: by 2002:a05:6830:449e:b0:806:ab05:c1dd with SMTP id 46e09a7af769-863f890b916mr961322a34.4.1796351875600;
        Thu, 03 Dec 2026 18:37:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm876971a34.22.2026.12.03.18.37.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:37:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v4 0/5] net: stmmac: support ethtool rx-all on
 sun8i
Date: Thu, 03 Dec 2026 19:37:43 -0700
Message-Id: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XP22rEIBAG4FcJXteikzgme9X3KL1QM9m15LCNb
 khZ8u6dpgtdCktBlFHn+/UqEs2RkjgUVzHTElOcRi6qp0KEkxuPJGPLtQAFqDWATBc/xMzLWEc
 5r67v5aIlIGIIHTgFSnDveaYurrv7KkbKcqQ1i7efEybeKeRv9nZ3po8LR+dbg3eJZJgGDjoUQ
 Ws0nrwypUMD0DReG1V6aFuLtgrUKt5ocNdPMeVp/ty/s+gd++flPJREZW3dWAvB4MtxcLF/5vh
 dXOBeMY8UYKVqSZWd57m2f5XyVwGlHyklK0o7h1ArQkf3yrZtX3tjbuauAQAA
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
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>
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

Patch 1 supersedes the standalone sun8i RX checksum-delivery fix [0].
The series also serializes changes to the register shared by RX DMA,
pause thresholds and runt forwarding before adding the rx-all switch.

[0] https://lore.kernel.org/r/20261125-submit-sun8i-rx-features-v1-v3-1-79273f18a028@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v4:
- Serialize live RX_CTL1 updates, including phylink pause configuration
  and RX DMA start/stop, before using the register for rx-all. Sashiko
  reported the ethtool/phylink race [1]; Codex helped implement and
  check the locking change.
- Record the H616 checksum status encoding and the two stmmac checksum
  fixes needed for backports in patch 1.
- Link to v3: https://patch.msgid.link/20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com

[1] https://lore.kernel.org/r/sashiko-outbox-247233@kernel.org/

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
James Hilliard (5):
      net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
      net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
      net: stmmac: dwmac-sun8i: serialize RX_CTL1 updates
      net: stmmac: add common RXALL handling
      net: stmmac: dwmac-sun8i: support ethtool rx-all

 drivers/net/ethernet/stmicro/stmmac/common.h       |  10 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 185 +++++++++++++++------
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   4 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   4 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   2 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  59 +++++--
 9 files changed, 191 insertions(+), 85 deletions(-)
---
base-commit: c1165beb053a652299b1503b2dd7674ced0b1596
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

