Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304630;
	b=swqzl2WNQUnpw5pb0xjTTyd/0+7RrQIzvPl0nXxS7/CsEiBjxSQ1S7ijn0Oe7NsR/p6h
	 geQzYyAokLd6cO/GpB/ZuIjyrK2LTTmSxAUlkkUaUvk3G9hX5XKnqxJKFWVRh43e8RZrr
	 EDbwhokqgRd8HrnckZ4SG1yAChc1SIdLU36hkBYgI2DZ2tU9CiSf+RrK5TMmR0+bpnPaZ
	 S7hWI1nf63NziNWbKOzi6BiBNk5RdFshA2wy3OKuwAGg2/xo0clmrKrFDvySp/k8glJu7
	 GwoUIaKy+VFpDSbExc+xV2pyMqKLNfmniIxbpEKPyaF/veS1RN8mkMhyJuQR9b9Cq0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=lLkyZTJvd/hX9t1kRBpeAonEKAPRuAMxojazo8XlBg0=;
	b=dfo8aSy4QLKaYmxgRIoaRU9CWyNN+R1ftaHRbn0vzU7QbFPEAx5uNIvx6s60N2FtMW1R
	 iF3ol6pHvjmoMhP6Bl+nOUQYd1fkCeprfwFxMPY33ZBLMkOCSq81/EsRWa9OS9y/yRPnQ
	 M9F0wxU42AdaCnZIyO2VqVGEENNi+PwiUhlh6jGK41T/NSSuvQgIQGqflwtD14kHjWbwT
	 HQ325vCHF+jDy1mjDhhD6Cmk60tOb0pwMrfeBbzI3J3r4USp0n90TVe07lCGHnbIgcOHG
	 6k+hW4U0FQ4+JwoyrAaXc4XE2GhOQxSuCFFyQc19nhrXHNIeKp6/i9CE/zf/M6oeiVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DA3TH0QD;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8E6606A31F
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 03:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA8E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DA3TH0QD
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9493e89d4f9so52035985a.2
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 19:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797304629; x=1797909429; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lLkyZTJvd/hX9t1kRBpeAonEKAPRuAMxojazo8XlBg0=;
        b=DA3TH0QDfYt/ts8f4PfCo2PFJSwLzPCHwIDHF5LVKuIqLjmMtm8u3PhBnYojGvkyYA
         T07tNcFK6ND6ZJ4ATAHWgIkTkWZ0zf7Wbh8VkxwPG3BsHjfasVEHgIL4tFN54ouqE1Mv
         nJEgL8UXCTIQNkimtdU8LFWy4Exgy+25/cgptNzuVk5JtVHDlbPWBShvFDaaR2c77vqy
         LsjlruhfndbPOIjsuXl6/61KGjKh0XrRTMV6yKeAGsRw2B05hlSSAybFMsbwKrS3ATI7
         ZJy6nPE8h0vraApCMtvnz8ROIUy1tqccLWa737/ESaagy+zYVpV+HKW8LOn52/Cwd8gH
         ktVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304629; x=1797909429;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lLkyZTJvd/hX9t1kRBpeAonEKAPRuAMxojazo8XlBg0=;
        b=VbB7DlQIGD7XqrAw6KaiqvcMXY/JOQuZ+YvbOwStSFRLQfvtKkt4gOuEdKDlis52v6
         jQV73/yzSR0wKPWZswpr1vK/njeo3XT9UVsnywZ97AaV+giHDKyn2l9vS8Vfn2yIKrF1
         MCBzvp5BK7AhMJCUs/Dyct8O8SeQPDuxUIm2O08F0CFow9i2cQvFH2zT8jvJbUz97b27
         RqFF+c8cAYYo0VU8yEX6pzefO/wx7LnZZ9eCz41/SgaSnvdLvaF/ixb28hUXNeECOd0Z
         NvYqEA9h2lP/B5fpj54K/VPx1mYn7PpizefMlCR8w5upI/3REyuKq37xukUjjVz2nZ4Q
         FNoA==
X-Forwarded-Encrypted: i=1; AL+hErH5axwHkBajIXWAo/aWi9e7DgD8uUmhu0ZCDzn3ePx7yKFV2a/cqKVh2/rs4xILrVALtwvuRoKcs+Hheg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+q0uAdqB+gAgZUK0FLtdxZUTX5/cj9crt6zMb2rG1GJmJpTjOc
	ZIR9qIR+AdqEQY9b5wTA1Mgykbvi+UDxCDlNkGviTWHOlBu9WXH4hk2imFhWge9xNi7fww7W6eE
	rbT3r9fw1Dg==
X-Received: from qkpp5.prod.google.com ([2002:a05:620a:565:b0:949:4c6b:168d])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:25d3:b0:949:6027:7580
 with SMTP id af79cd13be357-94b0044bee6mr1554043685a.83.1797304628445; Mon, 14
 Dec 2026 19:17:08 -0800 (PST)
Date: Mon, 14 Dec 2026 22:17:07 -0500
In-Reply-To: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
Message-ID: <willemb.318868f4d669c@google.com>
Subject: Re: [PATCH net-next v5 0/6] net: stmmac: support ethtool rx-all on sun8i
From: Willem de Bruijn <willemb@google.com>
To: James Hilliard <james.hilliard1@gmail.com>, netdev@vger.kernel.org, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	LABBE Corentin <clabbe.montjoie@gmail.com>, Willem de Bruijn <willemb@google.com>, 
	Nicolai Buchwitz <nbb@tipi-net.de>, Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	James Hilliard <james.hilliard1@gmail.com>, stable+noautosel@kernel.org
Content-Type: text/plain; charset="utf-8"

James Hilliard wrote:
> On H616 the PHY can count a bad-FCS frame even when it does not appear
> in a packet capture. Enabling rx-all lets a capture see the complete
> errored frames the MAC can forward. On this hardware, a 64-byte frame
> with a bad FCS reaches DMA, but a 63-byte one does not, even with runt
> forwarding enabled. Both lengths include the FCS.
> 
> Patch 1 supersedes the standalone sun8i RX checksum-delivery fix [0]
> and can be applied on its own. Including it here lets all six patches
> apply directly to net-next.
> 
> The checksum drops were observed on H616. The register races between
> phylink, RX queue reconfiguration and the rx-all switch were identified
> in the driver and checked with forced callback interleavings on the
> host. I have not observed those races on the board.
> 
> [0] https://lore.kernel.org/r/20261125-submit-sun8i-rx-features-v1-v3-1-79273f18a028@gmail.com/
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> 
> ---
> Changes in v5:
> - Count short complete frames as length errors and keep frames too
>   short for an Ethernet header out of both receive paths.
> - Opt the checksum fix out of AUTOSEL and document the checksum and
>   split-frame handling that older RX paths need.
> - Pass the MAC context to set_mac() and also serialize RX_CTL0 updates
>   between phylink and XDP reconfiguration.
> - Make either skb path use software checksum verification for a frame
>   marked with a wire error. Document RXALL register ownership on reset
>   and at runtime. Route live RXALL updates through the standard stmmac
>   callback wrapper with the RX clock held.
> - Link to v4: https://patch.msgid.link/20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com
> 
> Changes in v4:
> - Serialize live RX_CTL1 updates, including phylink pause configuration
>   and RX DMA start/stop, before using the register for rx-all. Sashiko
>   reported the ethtool/phylink race [1]; Codex helped implement and
>   check the locking change.
> - Record the H616 checksum status encoding and the two stmmac checksum
>   fixes needed for backports in patch 1.
> - Link to v3: https://patch.msgid.link/20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com
> 
> [1] https://lore.kernel.org/r/sashiko-outbox-247233@kernel.org/
> 
> Changes in v3:
> - Carry the checksum-delivery fix as patch 1 against net-next, superseding
>   its separate net submission and removing the external prerequisite.
> - Rebase onto net-next at 0a837a30e55b, following Willem's review.
> - Link to v2: https://patch.msgid.link/20261125-submit-sun8i-rxall-v1-v2-0-4de03fbde087@gmail.com
> 
> Changes in v2:
> - Drop the RX_CTL1 lock and leave DMA start, stop and mode setup unchanged.
> - Align the EMAC_RX_MD definition in a separate patch, as Andrew requested.
> - Apply rx-all alongside the other receive filters, independently of RX checksum reporting.
> - Link to v1: https://patch.msgid.link/20261122-submit-sun8i-rxall-v1-v1-0-607789772c56@gmail.com
> 
> ---
> James Hilliard (6):
>       net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
>       net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
>       net: stmmac: pass the MAC context to set_mac()
>       net: stmmac: dwmac-sun8i: serialize receive control updates
>       net: stmmac: add common RXALL handling
>       net: stmmac: dwmac-sun8i: support ethtool rx-all
> 
>  drivers/net/ethernet/stmicro/stmmac/common.h       |  14 +-
>  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 196 +++++++++++++++------
>  .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |   4 +-
>  drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   4 +-
>  drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c   |   3 +-
>  drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c    |   3 +-
>  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   7 +-
>  drivers/net/ethernet/stmicro/stmmac/hwif.c         |   2 +-
>  drivers/net/ethernet/stmicro/stmmac/hwif.h         |  10 +-
>  drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |   4 +-
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  77 +++++---
>  11 files changed, 222 insertions(+), 102 deletions(-)
> ---
> base-commit: d61ae230f2f0abf745283676f206950e8e545bf8
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
> change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020
> 
> Best regards,
> --  
> James Hilliard <james.hilliard1@gmail.com>
> 

This net-next series conflicts with recent net changes in
drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c; please rebase onto
current net-next and repost as v6.

pw-bot: cr
