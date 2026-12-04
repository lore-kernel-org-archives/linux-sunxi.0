Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351880;
	b=SbVSaYnBNATvGNOTbUo5dHlY28126uCWY74jZcIlix+URSFkqrPaYbdt6f1tT65eFJ4q
	 JJsnYcyp/2bHnPLVsb0PDTJJnYch251aQRQkI0E/tT7co8/HxSWHr7iETEL6a76RgLlbP
	 6I7G8TfLOvLHJgetk4kPOhBUyLQpPYh5qBo1T0O0i+MmfvQOua6PvU4WoKrxc2JYQ70OI
	 vOOtF9Nx6vYZ83p4LNuVXi2w6fkvyYXrnhPk4qoZyKiRFxHqRVMIrfJ2WR2HHiD63rtgz
	 5ZlGvZtITMK4/g1eAqvZLZPfODWEdHx8PRIvURqqDLVb1wlwyLM4fvkFNzW3nU0KGZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BQAQv9xoXL3i2badA2pK98nw1/tb8msGhkgknH4BVbI=;
	b=I8+Xj53RKMZtsjrQRAEiEecDTvUgFvqXpoU9UP5Rw5peYyzNrsk5E3XlccQZ0j2KjWz+
	 M60lGG59+oZb5m3n1obfTual566nUSACmLI1rH7BnVHcvFJvm3gjJd8+BN9ehyUP8+b0T
	 HjAm7WT/e4jQUxSlZySAvdV9ewZHRWYA14wKbuMACr8pLeLRx34JXsXvBaiD3JyIKA/cx
	 pXrAZcQvtJwC0cuRLxn5f1Y9ZBIPENTG8LNIRuwGVo4/CM8dl6wjHfyVHgZgIJj3tmr47
	 C1DlXm826dXlJexaD6x3IUSj6pdku+tAftNWtqUFjEuax6n+dJbe3uu6YezdqKDvRYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBfVPNDn;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE57606A684
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 02:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE57606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBfVPNDn
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-862aca1ed4dso210625a34.0
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 18:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351879; x=1796956679; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BQAQv9xoXL3i2badA2pK98nw1/tb8msGhkgknH4BVbI=;
        b=yBfVPNDn2/sci5KUjBazI4VCM45ciEhqdULaJyD0d6dXGmrrZxaf/eFFc1xfxswz8G
         Aki6qooVwBf0nhheRvXL/K0QiET4cYDsTWB9DMRXtXj/5WF5LNn+EsPX9pajokJiaE0u
         uLQsZmNl6oicx9omvA2UQw3FilwCSPkQGWtmR2ojHu8jGu+UA0h2ltdCDNu3pTyPInAd
         uFkkrC2FUkgq2+I8xXZY5RaRbY9knNZQs2/E9V43nKZGbcR0bpgC0t27ufcAwuPFt011
         oGUa5eD/2SR2EXcPRUCYT/5fQcBAleNrLafSOw7HTKfMpIIGj09RfSSXfk1Im8O6w92R
         4+1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351879; x=1796956679;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BQAQv9xoXL3i2badA2pK98nw1/tb8msGhkgknH4BVbI=;
        b=fPwhL5xTPtM0hdDIJ9YPEfwiZ4ghYjwV11jIygdGShHDb4Pvd/l4evk5rzg44cuiDD
         kBceC/F7UF4dQQ59kbfVwMZMXHPe3nRBiZOV0JXqzPtvSwVe6tmRZfzljWo8Pk9Iay8o
         /sjatsLHqwDZjErksNv4OO7Uk5PRUOfQQ2R4oiqIPCfIe3xYMdv0APjvrEMTnLud98T6
         eQ0YLz+UDEOTI4X+KOqjLvRqxmS2TWsvoHXS7mxqrNVwfhf+BNkTbTHz5bXVDI5yUcKX
         S8i0Xv517C0dIcmQVkd0SNFpLDa00NXckcIVsp7cmyCsXyprGbIMcPsw3s8Z9QQeNnJB
         IVAQ==
X-Forwarded-Encrypted: i=1; AL+hErH4vDpYWEtS2Z071ISq6rqMm1hzaB6R63YSl/6KKlt9/Leh06wFHItkM8HZcZIIakfy8SlBzlP1ON7fcA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8ZftRdvrUlh8xmNQieUtXiSy9jBYctjh42xFIX/p4vm65Viqjo
	zr4Y8Xk8jTvbjvnxpeVKD33RNkL8kaJiqJJXbe9OpcP6kqCGR2adHzCL
X-Gm-Gg: AZFdTZfeO8xgdCe4wAVuH3Eem7tooXtjW/UzwnLNh15lIP2rBHvqO8+B6kWzSjoc2Mf
	PdxHqyHGC8hadtRdzFYVlJ5WiHQFmskSO2jPm6KjnGq/swRQ79dA8TTxbvYEzgAqKHY2tJ3+kLz
	xLcZUz8Z+JwAkvUgPivGhrRg+1AtcoA5RYmcEHCoFW6rYWFoqb11VX4xzlCMwR3MQLdk8JWq/Cx
	28r473J9QInhY5xuzrT/2UCdJ6QJjQGZDQ3Q7HGuAj/R3m7spob/C0WTjgcikI50vQ17B5Bp24X
	hLBf2kooS+qY9Ov8UDL9XUlrds/LbqXBuqIPUC2mxX0CwochrCM01w3Po83GvXq+IIYkbI1+YKr
	wCnW4tahz7V3qDyqTrMX4ovnuP7aMk+N1vxGZoZWIMaOHHY8bU40FYqdct6XN/Ea2MPIQfu3ieW
	38sEdEXEo1iF+cRYGGN2O3mbZ1w9DgGLnBN7WVU3EvdpPhEGL7061w6PzWdtaQnPd9LCyU2t21D
	W4VcpkfEb2ypAZ+zZa30u+HFajYr+/T733i2RNVTjHjWIArjBH70DjRUVqXl23U04Yd5S271W0+
	OiqVzOg2PAc7jNm75Xy6qvXGuT/xpj9z8a+Qk51hLG171z0dhceJ4cQDjtPhujlcCdFumgWzP6P
	1k/2GojoytsyOp6u8yAM+RobxbCjcfxWib4w/et8FmMziCE+/ONVFlKuQsU1Ko5Tv6gClLbjDZV
	leb/NscG5dZq0SPJCpnqpgd5Xck7obt7cWBTlTTg+peu1HHQA4KE18YUo=
X-Received: by 2002:a05:6830:4388:b0:804:d4b0:a36 with SMTP id 46e09a7af769-863f89f1bfemr798901a34.27.1796351878624;
        Thu, 03 Dec 2026 18:37:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm876971a34.22.2026.12.03.18.37.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:37:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 03 Dec 2026 19:37:45 -0700
Subject: [PATCH net-next v4 2/5] net: stmmac: dwmac-sun8i: align EMAC_RX_MD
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
Message-Id: <20261203-submit-sun8i-rxall-v1-v4-2-af22aec6ae13@gmail.com>
References: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
In-Reply-To: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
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

Use tabs to align the receive mode bit with the receive error and
threshold definitions in the same register.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index a7e4fca50141..8377dc798537 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -197,7 +197,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 #define EMAC_FRM_FLT_MULTICAST          BIT(16)
 
 /* Used in RX_CTL1*/
-#define EMAC_RX_MD              BIT(1)
+#define EMAC_RX_MD		BIT(1)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0

-- 
2.53.0

