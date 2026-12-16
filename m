Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379415;
	b=weBvVZhjFIvhOn5ukcbTPubllB9UBvMYJujihjEGIRxu18P7GlJDSaKf//YslwqCXldA
	 WowRHL6GyPZ57rs5vzaueIGNFzLKskozPngEYemXGQsy4enzfY2KIX0Jeynhr8YAaIt9o
	 numSIXBFZPpam4eLcxZnlgmWBAdwzqxGptlcNHowVjejTMD9XZlQZ2Nk2VVeTw4+hqEpp
	 1fnLzWOiFIKOKpC5tDP3AyxEY+IXYAWC3w64wZXkhEtZOtU9SesgjN6FMh3DcVBOs0mbW
	 oXjSAp6PdTHrjbaxpxebgMAw/VxGo4+g5lpX9tF+2c4j3eqae0LBljVzL1w2LxK2rqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=R2O9ixsjiKLUJuRb29OcTSyZsQI1rKD89T0Os+kzNHA=;
	b=vo0wIAjSjovRd9oc/cwYHH3Hun/pqdHlavz+Jw0PEBAlw/b8+qxTeXZjCXwYV+ORvUfm
	 lBtE/zyaiTaYIeflvdEwjgG2ExJ18ZXa0IZ8lL0ubNrkr2NkG6l/RudvqelEZox/OMfeG
	 nx7992I6gg469qgoulMgem4ivcQU0QEhlKSdhfEX9KFz3SJ8NcSsi/D8ZVLufkVJhwmcq
	 aurpI7/rL2eLMTFjAKn94IVpNZWQ4Ap6ZVeSr9tXRopY5hx8zxMIBJl/m3NXqnDpjipDM
	 WMSCqvLBue1ndtHy/zJqxKgp7KlMSP79bIQemaI6dbOVbrs4aU58CybegUFCQvJiNiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tGTYFpl;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C475E606A69F
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 00:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C475E606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tGTYFpl
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8652e4a214bso1125957a34.0
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379414; x=1797984214; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R2O9ixsjiKLUJuRb29OcTSyZsQI1rKD89T0Os+kzNHA=;
        b=0tGTYFplj4Y15oZAe2Dqk0/GcRV+w6ZbMdoasuUMcEZsnXB77ScQx8QqM0SMkbJSVM
         eCJh6rR/V9V8zZv12XO7v38RWy/jizemKaI8H0AEoV58f/HusMRkCdI7JRqQ2AuPBbNy
         MckPQ8H+Y6EMZQmwnb3C0liMEzMTCFrG2VsHwjqPgTNnW6W+Fgdr5MYnYyI0HxSxVIkv
         DPwdFG8Y0HY13cUOHaDS2/TjYz2huU1w3BFV/p5NZ6dHS+wY1aRIQoqc1esAa4Y/DKHn
         6ShE9kVp+5heTkyNMlcu29Y+NxIF4PkAoUKc1IpkJe+mwdBy1qn3WLskNX/gJqFfhOlU
         wGiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379414; x=1797984214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R2O9ixsjiKLUJuRb29OcTSyZsQI1rKD89T0Os+kzNHA=;
        b=vMkgY+aq61SZLsZNFba2S2AmRdfTWvU0G3TuT6Kz/Hiu0AmiFWvrpGb5VOeYDo8NpT
         ddV367/LkrxRpfcDrJ9jytx7VnD12yrf4loq2Pp0ZFZGM+/F8KRIyCtVL56a7znNQ4SC
         Zhxvorl3IKkUhd3sjfa7LFwl03vDBCONZdaPB6+DCjErUMatrS1uSgmj9b0FT9gSIxVu
         szsK9DOlgY73ZgZH6UkjTVvEVownq5EJTax5dDtc2DF1JTgVTipCm2g6qEkNd8A4vE9A
         x13xfNFvJqYBMaDYvo1sR5XjaRQdQfa57jUNZDC3WlpGEg3mugxdw/2mnA9FwsVgjNza
         DoZw==
X-Forwarded-Encrypted: i=1; AL+hErGfWcj1DyOlg3o5XTNV9g7qd/yxIQY7pzKwn2Z77HFJ3EvJizyNodikUYeUx4OcrYw3wAWJtRQgF1Rr9g==@lists.linux.dev
X-Gm-Message-State: AB4q+uF3LvDzCPZQmmLI/2qaAVsU4+zmMzucLTq01/gew8geDXKbXJW6
	do3ayxmrgs9QbJsnoJoeYv+AtcRi80wAsNKzG/8OUbybWMxfMFFgKa27
X-Gm-Gg: AZFdTZelQa+9dg6Zalvc/yderNiyS6InV4uKWD2NScs2RWvRb3G9zFCf8205YCoYz7C
	BTwv04fKMOYNWSKtRC/6bsTVktsdY3LjYR7fgQ+cEecnnQuT8Ht+md8DxKWA7ESGcztYoHIQnIP
	WkYYOn2OtWho0udw/P6eexSqPOeSzPsQbOrz0eT6S3V/GhCk5SwQFI3CUSXkgJATqvdQHgAafB0
	4PgPge96q56DeqVO2BUwJIVGD28uXA5OL4Wpm27SgPGNeUcjTUVBRCV2Wm/m0ZEYcB5Zw+9Xg/x
	o5MQvsFT4HtHgHS0M0gPZeaGHUTpq9H/Pm9qBEcn19sGqY3PWrE08YLylPBUAIOQyYa8yrfP2SH
	UhVKWO3+15a4TYv0tdXLn4rrZW8mv2CbgZbmEmOJSpw1HVL3Io0gV++7ObqckU6gzshdO0g1aVV
	7BdQhs3yhS282bMmvu50mgDII0nB5apGz1tMODUBeyJdyF2FvUxlz+QfblOC0NAXiaF5/mLlhJi
	+YtRYpsgPxVQ5aS6wgWTod29RnbvFN7gijcOitNkZ8nlHWwLrsPhmHcj4+eC46lZ3ApZOPZOw5R
	J0zlgcwai2PDKQUUI5XvNyyWMcGZVpA3KUNFi/eRbQmXmk8tEh0eL91+SibsN/fabuxOV2bhCVD
	J/RzmFOVrOj80QqVeMzlcHJtcojbpT0iKh1sTec6irN3ILfMpkBBjGRf5En4z5YsRqTN47iXhbm
	YA63I+IOE2xp/Tbhpx+d7xxQoCKh07eMSo9RMMDQUvoc0fp/dfJTw2JrW/YK22lSRIqV6BfPfS7
	Oq/pn/b6xpbyWt/lxdeKLvo
X-Received: by 2002:a05:6830:1e6e:b0:866:1c56:2e3b with SMTP id 46e09a7af769-8661cdf729bmr182377a34.17.1797379413559;
        Tue, 15 Dec 2026 16:03:33 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:02 -0700
Subject: [PATCH v5 03/16] dmaengine: sun6i: fix physical channel index in
 interrupt handler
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-3-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

From: Hongling Zeng <zenghongling@kylinos.cn>

The interrupt handler iterates over register banks in the outer loop,
but the physical channel lookup uses only the inner loop index. It
therefore handles every bank as if it belonged to the first channels.

For controllers with eight channels per bank, interrupts from channels
8 and above are routed to channels 0-7. On A733, each bank covers one
channel, so every interrupt is routed to channel 0. This can falsely
complete descriptors for unrelated channels and corrupt their data.

Use the absolute channel index, calculated from the bank number and the
controller's configured number of channels per bank.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
[james: use the configured bank size and describe the A733 case]
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index a57f530c6f70..885cb237b2b9 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -605,7 +605,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 		sun6i_write_irq_stat(sdev, i, status);
 
 		for (j = 0; (j < sdev->cfg->num_channels_per_reg) && status; j++) {
-			pchan = sdev->pchans + j;
+			pchan = sdev->pchans + i * sdev->cfg->num_channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
 				if (vchan->cyclic) {

-- 
2.53.0

