Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665002;
	b=H9ehlLctUnWXCCvelDzirpKYV7entMgwHikECP2ALbzMDh174nwDJytWnqmsMwnkJncU
	 3lTs5hcn8UOx9qVRkXwBrk/2PAr43WF77+095QToeYDNc0iillfsLZH5KxhdK1NRFsYDz
	 rcUO7E7QLB3cZC4kzgaQQlEWQJc6hpIRZBGB5y2VqjaSTLmRUYjuepULbt9zLUckHhS8m
	 TW8oct2j4y/WstN+IqQ4R0oUM6ccKS+Etm0rKEBw7X2nPim1gX86BYmJZ3PSZsIp+/Xpq
	 VmriGqMUwCMnbsH/0KKToOFuIK1iteozEE8whp2D5diCfsMQHwTNmaunU5672+N8SIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
	b=NU5GS09uItvP72TkWkAV611ojoRdUFE2XVNdKRH7CyCDdwKjE62CxZ3nQBr65Cyb4bVY
	 CjJUpgvBmrDS2bGpVTJIQLzrdjAvVMJ+aW2E7HXKrZYzVZuBcqI13lUi+IRB3VMNDQ1JN
	 PGloXz72scDuogIQU6e5PeZ0PldxI/JISRCyEba2Vq1tR7s5avMob9PsvuffMdz3jsCj5
	 9sseI72fDxylI0bM3f9jU0v0c9+AcVIfZL65V5+TIva42Bu1f5Fm/QqDJzkhNbLUHuOGs
	 jq5j9HgM3xEsa98aQrWLBLQN3naWXoXVqlHQS28e9vrqfAJPyHnEqApZSTHavKLe9Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHLYyPYW;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C3ED606A683
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 07:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C3ED606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHLYyPYW
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-722d0f567c5so1447523eaf.3
        for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 23:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665000; x=1798269800; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=GHLYyPYWJlLDxgFhz1Xc44WTDlkMp4oyJx2Ke4eqPBYTeNjqTwntu4Bxfy+9uOIf2S
         FGja+A3cJIc91Q4Qh9SDhuIrr8to5+JD6khGRQNw6x7pPnv06AoOeRbdls19Dpg8pudE
         i3kBrNuPH2cPwtEQRCqPD6Xqq/PWnu81otbxNk0j4gO9LVz1ReU1ABHGHggRW31SVV03
         9GWdIPDTkJysFOw1yDn5ZmLUL8L/EEfGcW5Wa7x8nk7ic/aJEHoGMPW1scg1e1AxW9dq
         1vemeuhAsAuan7bhV6XAKVkrOZLnlJqIH3lkT8rrYgLrfiKYbJe4k6UrtLL5zmfm6d87
         RK8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665000; x=1798269800;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=P8Xnd5KzrsQpLbK/BcMy4TgWbo/QOnUV76Xf5Gr4MkxhzgPZtCSmYKRzHmsuWCC5h1
         gX/jr/U6lXeN4pjSl3r3M1mkr+/T4laeQzPsXqDMi3qvKCem4OTWK0ScGQCfhd7EUxHT
         Q2x9lYVFWZ8ko8HwP3Pumy9S4EOiNlRLKPtUsd6t9pz9B9B3TZE/JjTHIBi0T1njRRT/
         kGLArrIj0mDXsy4IDhmTnGUZs5NR9oXujNw7/3QKUuex6ukJTWpYXDRHcl74w7JrVg3x
         yiT3A9ZKcUnovngzvucreWRR0K1r8qJ5L8j7bmXJ3j4iedk1JV2p7kNP3n8cLPnaBwFd
         Rm3Q==
X-Forwarded-Encrypted: i=1; AL+hErF8OAGrdbO7iYyOXI6NJv+y4QguFezqHlbCykUocAuu1MHW+s7HMyLvAgb1KRh2OEoY4m4l6RoDO5amXQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFoxPsFjJkE98BqMD6d7NjJ9xFp1Nuhkt+ukHbslkxQo2cJDLzt
	lxfBTGoW73dKYkJquhs8jc31Zk98U5kWcNGU1NqrreCzZPvs0x8EUwqA
X-Gm-Gg: AZFdTZf6zrAU8ejseMR+fjM5WfzRsUdC6REsUaFWbg85sfHsJkf9UAjSNnbc6w9npdy
	T+tcXZC8vZVZtx6ae80LXKW/WRofwPqk/h9w2f+SL60YPOZM9nz5xO0Qd0tAr5dRsD00ocoo4cK
	VEsYnPXkQX2eaxst9EU0JxifPxR5P6VcMg4eXePGdvqDXD43WWEPzrid+3w7nhqUNIpW5eaXHnJ
	05WXPOkIowDgN4TT8CDeoEc5DdH2j2AizZAGIQEA2gqFPseD0WNshOgAgNcItSWW3nR4bUMftCB
	5uAVXU7kLzMDH+1rE0Mt2k1jKjOAv0iocEuci1HIRhUZbGnZn5GtAPYK1MG7SiEbAhHs+l8+lIw
	GbBJ64EU3OuVIh5wTB9PGzAvWj0d64C/4CQtWv6ByRcEveigpxFAmp6Xbr5n5tkOdMBQZmQYqx6
	oeh9bGJpkeZ+1CBRXzdV2SsJ3Z5huq1OZAbw1Jxkp0mC24bKN+ZwlzqxDmnXtXcCRIL8kJHq7i8
	7U6ziK8TPmOrkzli0CkQafg3KyUVG2fuFMYy9DQUg1pnjLIIDFfA/f+nI2sbnOrPtNqxkZ0C/OD
	wmXBmpe93hZK7vE0qBc2NQ3wI+2nBEoDxdmPrdicefhYj00jwbAPjV+EQgoaH7ggMWK0FubCZmL
	ayltwIkPRnhvV3l3OHiJGlYJHEozN6fyyFY/aCgRV3St0pYsGAdqrXeoVjMkNf62AC18RI5R6Y1
	05XIaA22Q3ZFXIX3guNqxbAbeQWidQRoYSqQINZ2PbIJ7wpY0atyeDC2zn1BHbGh9uw31LF2WYo
	Yg=
X-Received: by 2002:a05:6820:1382:b0:71d:fb1f:be3f with SMTP id 006d021491bc7-72eca5584e3mr452873eaf.79.1797665000334;
        Fri, 18 Dec 2026 23:23:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:08 -0700
Subject: [PATCH v5 3/8] dmaengine: sun4i: keep active byte count out of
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-3-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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

