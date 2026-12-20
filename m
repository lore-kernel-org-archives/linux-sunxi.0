Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730018;
	b=mQ7IbGny1wmi023SaboR9wg5itgr0TFU2bA4cbENZbYAhIjrtl/Vy9MYS92n/qLq642o
	 6ur0wUrbetKSa2jzPEJ8EKJb5C1kp/MQLnvZAW/Gm91BwW6/zi61CmXE70/UOOSuhpRN/
	 Hi9KT51t3DeI2W1R/PzLHWJ1cfSmPdoFFPfM7oOgjZ1eUHYs8ixH0bPBB5XvD0L7TAH8V
	 RiMLguhuu+KWzCS3RrBOLA7vxxE1yN7wv0a8ThF6J6Akxm1yuCSoC2GFqbik9i4n/txUN
	 7j2RloQnLBe6OOTmwZ3jrjkBvHDqJlmAB4PhIrnqIdJVL2MH3Pzb1XKCke8ZnsuUGyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XjAsnTglYoAPYtGAuXUjdH8QN16YxlWtzILi6I4XHfw=;
	b=ZNTSGLlxObGTvX0micvTOclbKk+waFZpYlau/v7qwpIgSDALxDCI6tpro7RS5rUuQiQm
	 Hhsz0L5if7+RcaSTqV0757e1YiAMIT3mtJFJd0VZQ/cAS41sqMNLLw+UOOPSylgGh9WCT
	 MdeK8GD6Bgj3NaxhuL+0zGFbx+ZNLmHqCCiALHBf+Sh5oN8x5Xuqv3fJAUeaj1OiDxx2N
	 o24nsPOx5QOPLOCG18y1jADZCrAiaflPnIdU23VYTLFt7Sg1MjGH/csBDwVtlErqwkZs2
	 dXFIAM79ixsGXZew7mxlPtD9PMvdCRUSAQkD60WAFg2FBm9Y17E68L1bvlKsXnCvUSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDdcEQiu;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCE6606A33F
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCE6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDdcEQiu
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8650c6922d4so1180084a34.1
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730017; x=1798334817; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjAsnTglYoAPYtGAuXUjdH8QN16YxlWtzILi6I4XHfw=;
        b=EDdcEQiuGXAhps4z3iwX4IEukCxEfFAa+hyhXLkeYZlO5v/eaYCDvBwNESsDN7ZiUX
         gBp1wTq7YXOb7iVDmXNSJPJuyBLZhPR9HtJ9+/dD3TQADRULK1LL9eJDgkMHgNLFt3CL
         2WLbRtUIUWQavVUWgukAYuqfvS9JrkubdF2MTAsu+MmfzoTGpVs4UUB75LMN3GR2tbKY
         ZNFBIOHJ42oaiIvAxS89x0uCAEAG11nrvm0ESJvDxtM4iWoz69b2go1LZzJXjJJlaeQ5
         n4AJZuFQdfZR2u80IbS31WM+9RUtrYd/0umHHdMyNxhHEjPWvfx7h3uurA7i6U1sJ9gL
         h+IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730017; x=1798334817;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XjAsnTglYoAPYtGAuXUjdH8QN16YxlWtzILi6I4XHfw=;
        b=bKQ03QoLeY0/B6X/YeVLVcXXtbepdRfqR/XLHAj7xnKNmNO6XE9cVKZwOUbsnV5bVn
         utMdZt7l34gZfd/TbH3TmdkgrKYdRD+n5knfrn9hJIlFdQp8QSEkza0ltR6+N/OzPrL5
         i0pPyyXlkROca/hON4Rx1tOpjcUepHJP9CSyDF8XuIclBJdA2SgpQqs2CHHemu7E4jW5
         506luJxQ532jxsna7PPzX9lYw6UE2YgKnNhUd5XkmAutDDtZVN9mGfv6hymuX8ADC53q
         bOeuub3cOh7Vz97kHOF7dpXnZG4Q2f5RksNvhwA27Ih3xetD3RHaBW3gg/A7teGxZ2cP
         JtGw==
X-Forwarded-Encrypted: i=1; AL+hErFB04tpm1i4u4MR36em/F2AJ58tmGEOm0kO90sW3NInb2Fpmrxjg4DS+sGrLde3k6kY423v/I8kF+lStA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHSC7jBXVJYk8U6gdZHDklYibPOMTop7H2eRCFZyHCC8c8eqlMN
	0vGWMEy1k0zfO/jVAO1bS6wFyAdadV+3TL2VVSO1MYzchdzoO1OXHH0+
X-Gm-Gg: AZFdTZd5CG/bfOMsXTv6JvnB5iPxQaXPtHgkBW4PH3qrB4X4nA0BbplT3NDlg0xNzTt
	zzTfsG3DDIIEcCYONXGKrwM8qqZhhwzM42fiF5oH6WlKtOALiiDWZ6GiXob2EUbMoXkURK5KHoH
	cdt7jnuJhU26mhRDz2QzLxy9NsSN/CK1NUNgNaM8n31CgE7azoVPiZjCmBLMozFxStXMf4w6kte
	AeuJ+BsM9j6bpf046y+T/EpG67eGy1c1AKLBO6hPHhEB0S2LtAJ8eOCixumaXKOTQpuJFh3gJRB
	eJc2l0nhExr9fHP6NB9a6c6ld5zD9BXfbiM/npPI1pnwNxtvUi5XHgeNJTUMUQSQ1Z9pkADbhwT
	9qTAxM9SiQF6aV4kiXjGP2Axru6q6SWKVKdtTf5VWCf/JyLiuS0GvsMMnd2BkRaY9FUYpn/+++G
	1PDrK0SdgJWjPYrczzo6CWV6wXTBuofudrR6n+WFr6vsGLTGDSZ6MfB43RtUI9hddoZtRZZD71O
	yz1Axo7BCo78yRXbUfupT5le8Ilocs0nyP2qm6+/5Nzpskwio4+2m1J9TN6uOoOQQWU/COCYsQK
	lgegjNVzsLmrVnMLcp9QrGYcS80cQB5r/3WIFPJPyUaa00q+k5+Lup929pXmsqIONZnPxGT3AMR
	ootwwye3Pn8fe954xxxdgdqkIPsHdqkw/MUoFPn2Rc6WpcoXul0L4uCa0lFx+OUhojE/7XhPK/x
	4DcrG+FdSKObMFCvKBtjCPTLK5Hj/t5B3/SHVGQxIsUXehFuLTDUk5OFxvnaWxCmSk2O+lFj5ZS
	6MC
X-Received: by 2002:a05:6820:188e:b0:726:96af:b8d with SMTP id 006d021491bc7-72ee2be37fbmr1629063eaf.85.1797730016675;
        Sat, 19 Dec 2026 17:26:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:11 -0700
Subject: [PATCH v6 02/16] dmaengine: sun6i: fix physical channel index in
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-2-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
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
index 495bf2e239de..6fc3a587d622 100644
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

