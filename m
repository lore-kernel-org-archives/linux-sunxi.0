Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730027;
	b=4EQ0023fK5HLZa6IPjNLg1bN1bMrqf+jaUB9fTSLJKlHZcGU7dlbnCcDawBv2DBvGdh+
	 aay48PNDlc+WEdVSoLEImX3CAySmHEb6N3dLuQY4JYiBE4ytO/D2511I8zi0yXeSBdbPs
	 AMD/XLqeEsaszUghPhDmAS00d6c1MwRAYNeJkOnmSh08oBYHPZpuKknbkf6ad2fE36gjb
	 Mgf5jKjtmcdKsYmd3lJ3NYKMQp5DnnJlSxo3nV53xPT7cyiVskD3pUSr1iQb2K40nrv9g
	 3q6Bh8J1iVFtXJs4Hy3rHSGRwZA9DhE/kMhi47buN0MqOkfuWxCIwxLdjhRJbM7B8ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QanKagcJaAIRnORo85Yy97ShR3RUBGv1mteZ4gsHqes=;
	b=jInRwe25tp2VxSUtyVLWnj4ODXiv3vYw0Np2izTj3HQDdsKG0Ub/NOp5cIkgUhGL/rJ8
	 qb53k1F1y2dRbC16Q1snxR6ydPDY6yzZPk13GBEwt25ZjpaWDYiboXOKcO3BsEAwj18tn
	 el2FiTIG7bXtoMnpFL9mwbdutQ4K1tZQNfWz/PVud3VBcvCseKGpfBgC5U+uc8qrnilrM
	 cPU3K7Eryd+PQfKLhsPnsbX+wpBx5ZjBSFTdmrb5o7Wc/CsxOpzXlGSm8xKpqvZURnrrt
	 lj76gnei6Bg6rYe4BM6TsVVM2UUmOVlYyfnfIFSeeC+jT9wabaLiREXJw1Ou3/k0AHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JItF13zA;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B53E9606A6B9
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B53E9606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JItF13zA
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-866154e7ca4so1405392a34.0
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730026; x=1798334826; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QanKagcJaAIRnORo85Yy97ShR3RUBGv1mteZ4gsHqes=;
        b=JItF13zA3orrfS1KnRDj57cwH597pRLqA0u8/P3rD+XBU4hrDNvS9p7LIl8S/1RBXF
         RaF15AVB/D7k6fguFl/5lO4OZO2Kzc7fIAXnYW2rlf6BlDWdKz/E+8lNgAwRM/uBBkcP
         4oNpXbGeay3WhReVYBKFhOe9Y5tI4/S7djhQfmy1KRdb3fzAIB6FXzGpMXxAGebKWfgQ
         zs5K7ckM35GGiJuBbYtcIzRTZL2+NmNfRt3dgc192mTON5ZYGHd/x9/pn7Q/BnNky/Qy
         mWm81CieFomDTui3AJEAgf1ki24Xw5BESS+s6LoZoUrfrePJHkipUjm91OjEUieDNigc
         szgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730026; x=1798334826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QanKagcJaAIRnORo85Yy97ShR3RUBGv1mteZ4gsHqes=;
        b=Ih+TD4zvCHu7M7KGzmcJynotDNLBDPjWTW6ClbC2Y4f1x6hX3iaBV3zfj5T7auCQ8v
         PrdjPrVJZasKjB3Ay5sKCeFqkDlcBvVib5UAjWcd5wYgkbjL9BQRHI7eYOAHoZ9kjrIb
         N5wlDY/fDzQ1BEkZCNLz66SzbuCwZ6+mXDJG1HEvcJ2U8ADCBo9Cu5oC8Xc6FVSfVmSc
         AWfutyHNGLewBFkpYYeelXgV/jcQcmg724+nLipVu3QYsfGmWGi1gKGbcHtYdNOCEX0n
         j/P1oCmN+GjC8gGpA84212oDa+7qz4JniJ8FWk5MC4PGqKZS3oXT4E6eWq4aO3o8wx/m
         47ng==
X-Forwarded-Encrypted: i=1; AL+hErHvBWOuDayIzNpfddOTI2PDNiJrm3KXREAa6jKmkitDERvuNKnjYtjPzgxnKLwBMUCFQsbLM9yomAqAhA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGNAfBaRCkx0F42amf8RKsDqeM7BVkdsEEBgtzpkiwMzU+vCUNk
	NYf5EWfQdx98j0Gdkd2Hrb3VdvRT/WDqk/2OrOL89Ei1ZSyLyKDQ3P9Y
X-Gm-Gg: AZFdTZeyL45TD4UU7O5t7NoPZ9im2XXKO3KYGMGH5pIkmdtYbSP2uZ0ddHtMQO5QZ8d
	LLrvlR1ryOUcLreVAOpAx1hff/smxJ7BJsyWRpuybY7dMNqhg2+JnAFZZAaShkkyW0x73qG1vGC
	aV5m9RT438f1pQN4Ky7TOsjrnH7c4izgXgKvJkkoPS1MXOluoOpzDndNgn9OlQ55MotN6SllYIX
	yM0eDEZgdZO+Tz0j+P2E4GYRIoqbImuxNkD3eLndJsTQq0HdPJs/kZntSz+ae3tQGNqEjLB/cKN
	RUsEEOGx5/VHFPXrkM0ziAsq47PFei5FBlQjH0XOsj33yOsqSURHlV4G/w3r/otq6F+A/Tj5DMy
	TZwb6KAMLqbrMwVy84il8NTwOF0w35v2UvTxx7TYVhLiVF5bF0Tdc7M2plXM+NDVZbFGqcvNAao
	TkZ5x9S08cE5KfrgyINndBSm/IKLwf3fvT/ATo4cAPHHFpNy5M+l5SSP+cab8T/6HDd1pSss8f5
	QkE0daBbwsCqY0QIhsvpw//Vrdk7ScROirVsk1kHXXagqaBpMrfbWxkFE+q+R+PdDoAO8y6LkBl
	hRpoigv8b+BzI9fI80VEuVej2VUltHNKIF/AL5PNHH8lOrzyn+oqKML/5mMg9kl5ESQHP/K/QWF
	e/Uz0IWKp3QoHPvSXwebsA7WUTWcZKH48Zj10KGEHQ3Ms2ec95mBNFrm34iCtVGo9J2DWo4+3Xh
	YPK78SL8W0zoDfIY+MK2vBM6uOuaVNY6Lc5ydfrrzNjDk/ljCNzAmV3UPDZAn3ey8/ugKeZJK2P
	nzZ
X-Received: by 2002:a05:6820:1353:b0:71b:cfa4:c1c4 with SMTP id 006d021491bc7-72ee09f88famr1717651eaf.48.1797730025696;
        Sat, 19 Dec 2026 17:27:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:19 -0700
Subject: [PATCH v6 10/16] dmaengine: sun6i: use the channel pause enable
 bit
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-10-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The channel pause register uses bit 0 to suspend DMA requests. Bit 1 is
reserved, but sun6i_dma_pause() writes only that bit and returns success.
An active peripheral transfer can therefore continue while its client
expects it to be paused, for example while the 8250 driver reads RX
residue and copies a partially filled receive buffer.

Use bit 0, as specified by the H616 DMA channel pause register.
This fixes the pause request itself; it does not add paused-state
reporting or change the handling of transactions already on the bus.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index dea496bed807..039b583c5c8e 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -71,7 +71,7 @@
 #define DMA_CHAN_ENABLE_STOP		0
 
 #define DMA_CHAN_PAUSE		0x04
-#define DMA_CHAN_PAUSE_PAUSE		BIT(1)
+#define DMA_CHAN_PAUSE_PAUSE		BIT(0)
 #define DMA_CHAN_PAUSE_RESUME		0
 
 #define DMA_CHAN_LLI_ADDR	0x08

-- 
2.53.0

