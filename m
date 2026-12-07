Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670838;
	b=nfv0pLReNnEdZV0h+FwRhHo/AbvjZO9+Fv3JlJVlddGfwGWdXkSnNOcUHN0eqQgNI43h
	 75XTN1nTOMGdddqN+A6YTv06WGcklKvvytre+KTGME7c4tNCK7FLKmS+rjuwlD2sgDC3/
	 CpTk+ws1iJ7fl6tzLibxWvtq/YbORbvcrE6Vk+sUJB0RgDD2TeLCPaYkUaoQhq6vqZ3GN
	 8oAXFNS/NV0p6/v/qw3O+zcRp8q9jKI28D8saO5pvuoHkWnutXYIUfZk8VH+ItoZOZBF4
	 +PMKWjyqBfewsXuJKSBUM9ux1CwyV62/WhaeMabePSdYhYLbVoKYeZdWCGoO+xD45lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=dgZh3RtqF9IvobmypQEFKyeUj7i1nuXwx+zNCHlRUFI=;
	b=mBFiwCSf6v9VnKwnMCwGUbFl+yQJj7GA+vmb/TAbvwWA/o9/EKa0GV7oo9zriaP1PM3+
	 xE16SmET2RvQ/NAxf4MibvKosDmKlUS1gzQobxHQ/8EOUCDP2acunQ4h2mK+yM95daNda
	 7NtZkTlHMeFFPYNEfW2eug0GLRhFCP0hC2H+qDrbUi9H8APg7vXACyFRlL4k/50QBhNqP
	 hjU42DP+LVNKMNQGhX4SoSHkpqhyE+nkt9VilBymWUoEnsccMtQSvTrDrJZmpDK39607J
	 BZ85LgXkHgB0f6nirGUzi4yWCM3lQ8pObdhNYRjtRfsniKpZ7qOx3IAXmScvG2Q7Png==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NyJPaMZT;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE390606A32D
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 19:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE390606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NyJPaMZT
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-845788309b4so1613292a34.1
        for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 11:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670837; x=1797275637; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dgZh3RtqF9IvobmypQEFKyeUj7i1nuXwx+zNCHlRUFI=;
        b=NyJPaMZTDlM/wYVf6ERdLOeOL5yZJYlY7aZWxdroY4v6ssTOrHLLcRW0tBYUImt7oZ
         X1P1uwh+CSdm8ItDgcVvTS8MLT/7qdXuOTfhQcez494mOvRzrNfVNmpYzAXiTZ1O5w5Z
         KNl5+ZaIEZ3uauj+LgrE11ZwBXS8QaIWX6YbOHOhu4TXwc85FyC9ItF1DKOk+hsdyOM6
         XkXWRUKuZQ+S1yt+7X4SO4N2D8vd6GHJa9uBaub9XPS1sFXGVYWY8sf0JMzaP+PX9Xzg
         xujoee4IsLxcCcUijbetZ4v22DdEkPkaicQDl8TOGgOGLZeqdl2HjmvI03KVkzjDr/8c
         O0Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670837; x=1797275637;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dgZh3RtqF9IvobmypQEFKyeUj7i1nuXwx+zNCHlRUFI=;
        b=Gr168oah05dd0vkc5ISZ5LW3RGPBq8YOvSwgAF2ERJUcQVlAx1T004TJyb/VgwS5OA
         oQAOChQpfbxAmIwOCsMGL3+1srDIXhSmBon9bKBIRfXj8f+RzB9ArIgyEI2mP4/hUXJA
         lyPRdylZ12ACaMtKOSroCfn+/7Y0Yu7B/KcD05BazZ9xjADYFIIm4N0JBHF0fvpmH4Eg
         Rtdf94F4Xrn2a7oIEjDqCyqm2cdaIP+S1R+AUjnbXWK8xFw1MuZesf/O7ShixGHq72m8
         NmlU5lu60sCLiOpeVhU7ixcmZydk82aIQnaeTF/M2N28y8ypWV5KuVk5YauoterlbgMB
         bm2Q==
X-Forwarded-Encrypted: i=1; AL+hErEbTFbrsJs6VvjEgowfeRhXPb58m/7Rdtx84PgpTZcwAxmgeVt5ZP6rytJuUkCLWwGOA6ZupojGptNSrA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+c0Ze5XA87ATxD3mwSOf9bGFcWT4UrA/FVB41xKT63tLI91wF8
	o8ywk4cf83FtvfPM034DTru/f/0ay7MxCqpqp1J1Rl9LkBIR5lSnLZBJ
X-Gm-Gg: AZFdTZeVm7hSigN5ThoBxraZcXAhpuIduF4ij49JHntib64jwyHbSXqij6uoXPV28x6
	nRtZa7gFNH2ZSRuCo6HlYj9RbKnhuOc6z7Up6Fs2sQ4fLFYSPot/+eg2UfPA7DMr0YYmQrRO0+E
	sP9WtRn3BoPfAdqX6nBiEYvDB4F4fEo7EhfrqNWC5DH8O9VCZjQFEf5RaInDK/3+7QVtaX0H+4Q
	Tp0XIeOznJzpp4+OLkmQHTPPCta1A6vb+o4dm3nHNGagpKvzrVvwCY+PZ1m6K3AfWeAV1v7yDaG
	tQRAhfvLi1MG65F8IpRYi3UARKwkzTmtGtPmaEkUuqX0Vp3muLICdk4j1RvqO98aksGEG9PNRJi
	GYHMXIHaUEg21iaGQt+ZvYApnD/YbTyCeucoBMbkr4atwkCGycoskbBbbhxxrGQ8Kgc6XhJU0l6
	K+Xxim3xjyhlZJROPxqD7sPEzQNbfN/GjTTrYdxmouNSAkBTlk7fWU/+klp2fTWNz1RcrenwNTH
	LuCUch3SBcEGl5z/7g4WMb8Kx+CzG42sj6dAZPcPJHrbF+aHZjV1huqkKJeQ/hwxDXFqTVf1wrK
	T3TPB9Fyzi4qQy+rsLYLpWe0GTy7p/5Lk2iNryjZLssquW6eEQk2Wl0puAp9pYvGiCxVxD/9oIL
	vngaVMrUTi1BOMAVPj1NZR+sV8gbSyny7IkhMNtZ5xy2K88UlUp7WxxUQ0FNEZ1CBhA+N61uyK0
	aPgybgiWEloVF99RZsnbjcYV3EUCliIHVknJ+mNpMJZPyRlQV9RPWNWrA/Bewmnh1vJb2Kdete1
	IFY
X-Received: by 2002:a05:6808:198d:b0:567:f627:67f9 with SMTP id 5614622812f47-57f203ec470mr12019641b6e.5.1796670836805;
        Mon, 07 Dec 2026 11:13:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm7791944b6e.10.2026.12.07.11.13.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:13:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v5 0/6] net: stmmac: support ethtool rx-all on
 sun8i
Date: Mon, 07 Dec 2026 12:12:24 -0700
Message-Id: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XP22rDMAwG4Fcpvp6HLMeH9mrvMXbhOHLrkcOWp
 CGj5N2nZYWFQhgYGyHr++2bGKjPNIjT4SZ6mvKQu5YL83QQ8RLaM8lccS0Q0CqFKIdr2eSRj9Z
 n2c+hruWkJFprY0wYAEHw7EdPKc+r+ypaGmVL8yjefjtMvFMcf9j73Z4+rxw93gfKMJCMXcNBp
 0NlVSDUkDBBKJMrDHptnU0I9miAPJnClMmv+iUPY9d/rd+Z1Ir983JeIC0454/OYTT25dyEXD9
 z/CpOuFXMnoKsFBWBTiXv3j0q+k9BUHuKZgVUCBY9kA30qBRbRe8pBSshIQaKbCi9VZZl+Qb8V
 r4G9AEAAA==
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
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev

On H616 the PHY can count a bad-FCS frame even when it does not appear
in a packet capture. Enabling rx-all lets a capture see the complete
errored frames the MAC can forward. On this hardware, a 64-byte frame
with a bad FCS reaches DMA, but a 63-byte one does not, even with runt
forwarding enabled. Both lengths include the FCS.

Patch 1 supersedes the standalone sun8i RX checksum-delivery fix [0]
and can be applied on its own. Including it here lets all six patches
apply directly to net-next.

The checksum drops were observed on H616. The register races between
phylink, RX queue reconfiguration and the rx-all switch were identified
in the driver and checked with forced callback interleavings on the
host. I have not observed those races on the board.

[0] https://lore.kernel.org/r/20261125-submit-sun8i-rx-features-v1-v3-1-79273f18a028@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v5:
- Count short complete frames as length errors and keep frames too
  short for an Ethernet header out of both receive paths.
- Opt the checksum fix out of AUTOSEL and document the checksum and
  split-frame handling that older RX paths need.
- Pass the MAC context to set_mac() and also serialize RX_CTL0 updates
  between phylink and XDP reconfiguration.
- Make either skb path use software checksum verification for a frame
  marked with a wire error. Document RXALL register ownership on reset
  and at runtime. Route live RXALL updates through the standard stmmac
  callback wrapper with the RX clock held.
- Link to v4: https://patch.msgid.link/20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com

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
James Hilliard (6):
      net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
      net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
      net: stmmac: pass the MAC context to set_mac()
      net: stmmac: dwmac-sun8i: serialize receive control updates
      net: stmmac: add common RXALL handling
      net: stmmac: dwmac-sun8i: support ethtool rx-all

 drivers/net/ethernet/stmicro/stmmac/common.h       |  14 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 196 +++++++++++++++------
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c   |   3 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c    |   3 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   7 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   2 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  10 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  77 +++++---
 11 files changed, 222 insertions(+), 102 deletions(-)
---
base-commit: d61ae230f2f0abf745283676f206950e8e545bf8
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

