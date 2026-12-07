Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670841;
	b=gVLfsS7wXIElI4r/JSVDh+3ZxU758GMtDa0Lxjx1r4iQXLDpGu5kX2lBPrgJcz7SrcQe
	 VJYpLNKLjHHr7N/27/A5V4vA5IfgCE389PshIZCrUbDgYINxlqseqwvu4VOIATXOLmMNk
	 eHrOW7RJ4wj/+K1VhZv4OZsNEYQW/KONfTEYk1Cx/Eci1Aa4IadDOZDsy2ZxEWmjumn1j
	 sCQMhpfmYXxMnmKWZ97uq/kA/Ttm3w16W/2DMJQmyVIAx1fyUYEBtwEVCB66SpqtuHjuR
	 FoNGTEmdgqUOq8/+WI/onfqPMS7I+i7iXgW3sBOsLnkhfK/ZcPjsvQf3sA9KaHWCSyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=hCgYj9xKDdD38k8H7dk1dHafZhOGYpPwPKtuVprXffw=;
	b=lf1eLiu6GWDLoYflJ4Gm2iwZUEHk89ZxucNfbqZgjX6yA8SuiviicFmickggPgIGKlBB
	 URW44Xc8h1eV32RAMeaEFYWGUkdcdyKCv2Xrut930koidxLeYKgchV2C4LexFULzT1Bfw
	 UyOGHkOSzSiQ2Dz5XP+3bWAKKcSNN//bl4whcjjTKgRVhzTE1aWrgIJmulyisiqItDhcM
	 0pJCN7/GRPidZg8qZVfn5aVBqny511X4585WlFoeZKgdpvG8m15a0JDkwLphjlsXuRDC9
	 F9sOf0OAj4EXFmvZ07F1RY7fyjlFGFPl9slRkekRXZpYYGc9nLOZLXd9Qvoj5c/mWzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tLMBCNu/";
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D658D606A31D
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 19:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D658D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tLMBCNu/
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4a76f63b243so138860fac.0
        for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 11:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670840; x=1797275640; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hCgYj9xKDdD38k8H7dk1dHafZhOGYpPwPKtuVprXffw=;
        b=tLMBCNu/98hbVKS/lxysvwx1RDW54br9mQvLKYZDNnFgZAXkXL1r8hUwqSMuRrOU3b
         WNWIX3m9ZaFCA6IRXXTTlZt276pKG7WZeAMZTkEXFRlzmZ0z48k7dU0YLt90uLPqQJTc
         oDjLPVwGu3FvFvjfQk1DD039s79FiRL2UX9KLaxdARSI3CVX43xHkMCLkqspmdl54nxd
         UPdsr4qbM/JK/ViVr/4+vPLbfNmtwmn3JdWcetNNHSgNdc8h0eiJf2pMBgZzg/ST0U3S
         v9WPHkCK8v9zZ+9xo1stWyWPF7O9pyGcmJrwEE03flq1OtMsO4W6dRKkeHMOL3BPlGhj
         km1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670840; x=1797275640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hCgYj9xKDdD38k8H7dk1dHafZhOGYpPwPKtuVprXffw=;
        b=mQoi83riYiTBJDi85UFSQibQkJLIAtqIlpq/oAxOWCKaSk+k9YU0969FWLga1PWfhb
         Ipgeq+iXZg3g/bldMDjij/cvVjqBvlnoy62avzfkXN3aZaxqeHfmkb8GQWko6NeEY4eD
         kgzYb5GtiJwld4TQlm38XgC8j5z3s8mILZYDJ2S57tGdIGCPRx6aNTYi8B7EypQ3L4v8
         OxEJXOauAojhtQXzg1zeWYGtineIz5o17jRFw5/TNDgmxcMygrOMKm9BJD7WK5VBDL2B
         3pK9htg1R6khrQeEHLZ4KSirt8YWRRyEIcrvDLohumPzyZwsMBT08EcxCfLxHpScLnlR
         8r/Q==
X-Forwarded-Encrypted: i=1; AL+hErF02+7tEswZlWOG4NfsxvjaYHQyYUszA9AIrdGJi/0OZ7+baWgHIL5Ft0LZQU3Y4QDju9lucpDTJ/aQCQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/FLl94275mRFRIJAWvXfWrSV9xKVcLnCqm/lgrmVf58u5jbfbV
	5sfEW69FaXyarkYwBdS/7pn2vLNcXt9aTQpXulLEn44jhI+Nk61rbaNi
X-Gm-Gg: AZFdTZdyS7ls+T6XNToqVX/h9ssOJX+gmchxKKGgeaRxC2F4cQ0kSEuo7Z6AhfXsScS
	fftJdo90hcnM2JudbXN+pPnaOjPzQjzR5KTt3eMtbX01wwO6IdSgpMj4MOfM4s+YGmlDjgo8ItT
	68QhXk9+YlduB3Ob4qOXUxV/3IVsUesFuVypDmnEqT4dC/fdBjK9CIxMRARnGWaDgjb3sMwGQE9
	PEF+gm9UQuM0jFycleCtEaDzAV/ILMD7gndW8ejBUk41kSsQHEi8j0le9Aa5nFVhVptSBJWfXfP
	AhgLJRMoYJZACEGElU64/Trl0ZQPfnfGgU0CX7cZFAKHeaLMlqkJJIMExBVNNkILsHv8tWqvB5G
	AMo7bEm/rNP7nHWdkct27hdGlLACnw7EtUqmTbfG5g2S/ieUhLcB1GshR262xqCDnJ1w/8o3SZe
	OOpKv+O3pksSkP80wntw4r6Ks0OY2HrNTXI62ztcsbkJ3SivJT6Cpcr9JPaZ+Qby9i/zfCmKa6B
	EdyalKke36g8H48DKaFfEMkddpXUoxal2p5eBuJvkRVw5kwx1P6qLD5zqTQnKhLAtSq/QhFy07z
	m6P6Y6KKPnM2q0PJLWBPLGHb/SBzC1hrvJ6JElo9Kzl8UDWjYfwKW3nBUFc/A028Vyix3K89Efx
	sigoV9vMNv1snABT6FOJDFZD8p9Nx+ZdRHXtrPOHgn1xjxvOYItFiJjngtGtgXW/uxPOvU1xGgB
	1/f3hX3rroU2QjjyRgC54evUqSHmxLCRyXwecGslrQSHU4PLLzdROhOBE=
X-Received: by 2002:a05:6808:1a02:b0:567:ad23:2435 with SMTP id 5614622812f47-57f7aaeb632mr354426b6e.18.1796670839825;
        Mon, 07 Dec 2026 11:13:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm7791944b6e.10.2026.12.07.11.13.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:13:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 12:12:26 -0700
Subject: [PATCH net-next v5 2/6] net: stmmac: dwmac-sun8i: align EMAC_RX_MD
 with tabs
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
Message-Id: <20261207-submit-sun8i-rxall-v1-v5-2-218cf8d99913@gmail.com>
References: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
In-Reply-To: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Use tabs to align the receive mode bit with the receive error and
threshold definitions in the same register.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index aca604fc8354..f9c39c0f3bfb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -196,7 +196,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 #define EMAC_FRM_FLT_MULTICAST          BIT(16)
 
 /* Used in RX_CTL1*/
-#define EMAC_RX_MD              BIT(1)
+#define EMAC_RX_MD		BIT(1)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0

-- 
2.53.0

