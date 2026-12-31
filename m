Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733563;
	b=Uv/EWfCdQ5JCaG7VCaNaHCwUYml/cYt3WKZvo0eV+6pWdJLd2thpocO8dnFbISFajbVX
	 nlL8aP9Sp54lWLwG5vwLEzC9+oAFBOxg5mKf4QzrztIPsFFOS6lEqdJ8zMOa7ho8DtxB7
	 EwAKkCqyFcE7qrHzYKgnXuTFrIt4qWuegwNld7L77klx33yo+/1nHVD17fjVz11cb4+aR
	 XDk2j4Y4RCtI1hNtxqHZE6jCBfho/QAeq1iTSoUoj92mW/MqxC946RkOz4aiQrD/e579c
	 ACI+5+eGl7XNXObjOc6FA1J1z2DKukhsD3LsztcmThJL2Y4nOFxqyRjhy3axzohI1fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
	b=oCWetq0ROg3bGXrXqc0X+MFHHA7uOwVz9WYbRwpVqiSr4TTS7V/Lxd3aXc6/2hCu+p2B
	 YXw+WzT5UvzqOEY1d231yCo54ixm79f2mG+1PZRI1kmcdph02OFrw3UuC3Pvg701LxtB5
	 NNA/zraiJ4oMxoFwCZydBc8ugVhWa37dAxjOrszKkKabI0v/Nac9sj5WOU/LC8BDf5TwF
	 ZbZAVbgkI+Anx9uq7f5itc24OfdPRzGLbcETS3+lUQ4eZE6uYEry76nCp/dZWAerFeeY9
	 wSvODjHT6fNCohQOm23DSzEeDDXmio9iiEojempzOjShZYkwpBRKrbRHwesqZnmpVow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bdIJbKVA;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1878A606A68C
	for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 16:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1878A606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bdIJbKVA
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-866c0001811so3495690a34.3
        for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 08:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733562; x=1799338362; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=bdIJbKVAtxudteg5aRdHQrmq2KgYEDXqyvVqZT1jniMgYKj6tzscuCeudpC9Mbieib
         2DnCV6SaSYsjjbT9lwH0oEM+3D1LhXPlE9oktFf9kxEndIHeyzgnjt5AnWGEG1Ffv6iL
         k+8NeRscf2l3olVgx3toL6hlDQ/KmWh1UZOlC0tg/D+H+BkG/mTVBQcr58DLG2abyBcZ
         kh8IpmMEZNktybCHFYvFu31OW8hn4KZWRImwr91o4cVWOXSj8LIKzeQxA2XZ67tX6tTQ
         EIXV9HBvN6+mHNoEP4FlDDtbp/u6eKwT3JUUkV6SbYAB9P/GboDG/LKSN0wVZpG6IIi1
         1ZMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733562; x=1799338362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=rwqWv1ccSusO7x/bxiI4jNZ4fY4TjzMxA6dWXQHTrvzQeRiEzItF66XJ8Ph47ZwBTe
         G3iCrT2Exvn+2NL3Uqs08xzpNZqzMkQT/VlLY+7LgjjIlKRNVP7usq8ZkOftFFU9fCqs
         3k/h9gpraijGGW6Fc+8WWXr9fMsOwyb0w8Wk5iFmpI7U2uKAASaLM5asHaE4rLwAeCe3
         k3D6kDJsvBd7gbr/LP3x1t8DhMmKCpiNVcgdx9TlxFpPNaK0xXKoT69KkNvPYX+vRiOV
         C6Af3pgGz3VG7dDJzf/bLm0L6rY4PJHKY71GZ+Mr5oDXYj7vKuYAgxFn5CAIX1YIBcsf
         wClw==
X-Forwarded-Encrypted: i=1; AL+hErGmWw1MVPm+qd7CfzzKDJfXiw0yud3Nxe5eoNOwHW5L0iBLq/HwM/O1PwitTRBxw73JtJtevCeBCjGMWw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFPlVXfFcGfWsju71PH026ovyd3DzhvnwWguu2yAQUbbyU+sQuq
	rd9RjGfF8bXh8vGaSlaxp3GjYbcQFCHUkiVFBJSXyEJnUnai+l8kmtgT
X-Gm-Gg: AZFdTZcPiUpDOgYNpPhnosGuBf7FY6RF5dK2xeHvJTKNcZ6rGQDgYewYkdN1htPGYIV
	OK6ab7yTsmiw4OSKkipsmm/Nqyq6gMw8TnX7hvFHPBD/krwv/UaQ1LQc5S8bojma4+mZVNLafQv
	mmGPrH1OA6cHI38VKa+X2PBE6sEiBY24lAiyjNhRdaneZXGTQxpdWPOFLBRpOyHwsOK25TJRRuZ
	ulGko1cKTWiMZRFv1EAy/1VtITOcaSs6UZI6lA8JgGFvRw47xNbZaLvJMCf49hfiKH1RKrvhILg
	XcM65Bq5Ufr25Rshaf5ixak+NBLTS3zHdDAG1zc9Kp/BXrHsZwfB2bGlL5dx8F8viSXdGq+FlDc
	LUOw8KWrBgOEgLAfoyNZXsUyEnvEaFyEBms+3oalwib5KBBdiQlr3ovUhZT3KIbbckxNXgbFN94
	gWHbmcVZq8lfaB8km2lGpNQd8z7effW1EpjFweR32LkqzJ8g9Ax+W71xE3Il4KOZGHrodmsooxb
	eF+6qOQxnHg0v9SMmczRL7CAo1Tz0JPSOoi7DXnAj45onZRwsdeERhNguGeQNh/TotrfwWRnjnK
	SXz+H7Y9DAIZlf/O6YRHJ0pNjINbam3TNEmpwGEV2f/pDUoe64GL146KKEip5z9UErKeDc6G+Iu
	K5hOIqVU7TzXqk2bN30d81om6gNXJvlhlHwoD3qYrAcwTQLc9Wa4DrpnDBjpQZD93w9edrX5oT6
	TsbwL4akMjW78wvQ4XNN2pTHczCyzkOGuROWZ73zQQSG/VSKtIMTeY8F8fOHc8a+VTz7c9PkrHG
	udl
X-Received: by 2002:a05:6830:25c4:b0:864:4b5d:8a79 with SMTP id 46e09a7af769-86684021a89mr25429146a34.18.1798733562103;
        Thu, 31 Dec 2026 08:12:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:32 -0700
Subject: [PATCH v7 3/8] dmaengine: sun4i: keep active byte count out of
 queued residue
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-3-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When a second transfer is queued on a virtual channel, querying its
residue can include the remaining byte count of the transfer already
running on the physical channel. That hardware count does not belong to
the queued cookie, so the reported residue can be wrong. The physical
channel pointer is also sampled before taking the virtual channel lock,
racing with completion and termination.

Read the physical channel pointer under the virtual channel lock and
use its byte count only when the queried descriptor's first promise is
the promise currently running. A queued descriptor then reports its
full remaining length.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 776b3951ea1c..94f17ad15ba6 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -1047,7 +1047,7 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 					   struct dma_tx_state *state)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
-	struct sun4i_dma_pchan *pchan = vchan->pchan;
+	struct sun4i_dma_pchan *pchan;
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
 	struct virt_dma_desc *vd;
@@ -1075,7 +1075,8 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 	 */
 	promise = list_first_entry_or_null(&contract->demands,
 					   struct sun4i_dma_promise, list);
-	if (promise && pchan) {
+	pchan = vchan->pchan;
+	if (promise && pchan && promise == vchan->processing) {
 		bytes -= promise->len;
 		if (pchan->is_dedicated)
 			bytes += readl(pchan->base + SUN4I_DDMA_BYTE_COUNT_REG);

-- 
2.53.0

