Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379425;
	b=GIx6zsDSVcdPDztI4Zmuy6uL6cnHmeb4vqDJf1nzNcpYBJHNCGX4QD0Uga0P4VyB8V//
	 6VNTtL5w+WFBGKEE+bMzjICZJn7STOdJ2aKP+cjbjiR2poHVJd3aaT3j/4yv7BKh1vhla
	 vlcJTOgbIFX/qMkrcWk/rE7yVQkY1PFX8fKApv1Ubaxdk0B/IDj9UKONiOI/Yx9WWcpF8
	 dxvlSSu79aoc1LbpjoS45prYgDEN1NRH3dqLB4jf8Exl+LS5u0HiBrODRlunpAhsR6YRP
	 kZJ7u3tdrnoJBplyRfIS0tfqWFKdnFWhONyE1HS5L1stVZu0AYs1nl8kV8TG4SB4nCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
	b=lrSXGyNNWga5Ttb2nRCIfVWjdRynxnKQrerpkL5dtatm3SKFGGOsiTqsAWJ/w0ygWhv4
	 Ul2UNfaVQCxdMALhOIJZJrID91a5WYb3jvU2lSCfPFXcjsAte7jqvFUuXoeUu0Cg8a+rR
	 a1mURRDqbA9JnxSvVyWSajRUHLNHa2FTofyypvhh7g9LEKY0rC38HcOXZnF8lBo2UKmEm
	 UlF1duKisY7aGaRohK/keAbWxipBI3k/DBEQ5G63P0rrVa1po5f5FPhP9+XOJeB+mP6Ca
	 fnl7Vrskh+kxT1HoEZ8ObBNoHQaxB1z6B/DoVzn/JDFiu24mjw5QoRMl3B8bHRC8I9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQSCI7w7;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B18460A380B
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 00:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B18460A380B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQSCI7w7
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-843cf077f10so1171331a34.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379424; x=1797984224; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
        b=TQSCI7w79nANhQHpt15w0Sc8aNJEKStFQX1k3gDvjWJt5b2Zo/jyF+N9QgrhhsOSW9
         crLIfILh4xLbCwf7/3yOwtjXuw8E3aDFDyU5BLlo7ezGlS1JJ5cDCdduJDm3G+uoTRuc
         XebRQBKv+fT5qFFbsTGQ/rDtxUv4xAJp15XZZep+gCAC9anEAswjA5qzv4ltotl6uZEB
         TOgDPLK4ZzNZHPfkTbRzEIWnkAcCj+gd+TiPf/rIoRK0FLiIKCFI0UmAbvrJnl7PGleb
         6tzmO64e4XNu3qhtxa27SJrl+fTWpV2Y7RxpmxqJSLsAkD5xHxUBMp3NaEmlcz7RS+sQ
         oU5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379424; x=1797984224;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
        b=QteJiweoEXIY8DfxUdfdA8h6L1/Y6kLBdn+E7vQd0D/5St0IPB+oEI6D/GCCll3azh
         tGpcVXUBLjQz2fdOCUVJoEoz1rzFsYRndSDq60pEhhOgIXJAyOKog2QiVK2imsXDFmdq
         mmD5WBLkFm9AV0gh0oN/wQhw+ECDZ0XBfYTDyU1AAKg10vtwninYh/07wUNRrEBVZcO1
         umnNfn+AYBtzUYYCsG9h9/uIgsDTOMOvA8lurb1+oxEJz/ksbQdiYd6VTiPIzmGblT7H
         u8ZAN0p9e/Ta/1KrCO7Zm7n6ci9RlV7Zsl9NFk12W5Q2qr7/z7aMWHJQj2bmL89Ijzv7
         firA==
X-Forwarded-Encrypted: i=1; AL+hErHB0h2mCGKDVsnT1ozrHZYdErFfuF8yfRscGxe4GOFmRleuuCVCzam5PuYoTq0CC36wZ3PoXAAfrGVeww==@lists.linux.dev
X-Gm-Message-State: AB4q+uHTbz2K4bJy9RyExE4f07uyuBynqpeO00EoMXuGVIv9sreiyDbN
	sqVdvN+c9h6nhxqNH9GxBt/BFmipV/5yp/h9fN1aKz4cJO9GpZtlMJMqSNQalRwF9iI=
X-Gm-Gg: AZFdTZes0Z2jY1tjJF4yMQFwkgpojJSkZp1G1hXLzRxdjS6Wc90aGtiCuGIxUdnZXK+
	LI3YLatCXrXU1q/Isp4NdZL1VCXIq5xG8EZ52Jjpfv5d52J42xIS71yJMaE6wHVhleHGamUQ447
	7YHmqueMjPpJjvRfQAEVJwXJcIOKii2QH28jyMT3bxYSvZjl+Aot27mwmS/p1ROoRyarvfAolWQ
	i+nl7V0bNPsbj2Ddbs/LuEKtanMwkmnCU+KfccnQT9LtS6yzwRqWcLtdJH6JpJ9G3GFQUSGHwFa
	u3QQzXe5RiBzxSZFQJenP9tONk6pVY2hURmWfni5+WLiNnlaGPocjFcNe4bx1URq3QHZ6t+h6FA
	X16l0qA9tnLplIncdMrZC9oOxnBzxgzDlqb0DjbdGy1xkXVFm4ST1NzvEZbOo7/6qWsMsfQzPPE
	5gJ7L+fWNL6Vum5rvfA58gujvhgx1DfPAqg7fRZeNXyemSHLC63xZGYIWWXoGf5JreQWM4wKW87
	Meqh/Wh9gRkcafi/Ms5zHdKxttw4xX9fv4TqFLup2PE1teLpSmdK0wEIdcHnA1ZT/Cv26fmWHO1
	GOViEOIjuxz1YKZhrHfKpKswhDD/ZEa3l+YdUNZseEUIPK6HouB4nqkK7+PT+vBVzHDtQY8+7G4
	KqQH+T1aF+bvkPPC+hvD5cNa8THRo7NskKxJLRVLxMnxTbZvX0dbhUqbMa/q2XAC85etKh3PHn7
	tOyULnH6OecRChVOzVj7nGwoaBvAvOq116uB8EuYBpcbWz0kfjjv+UXzg12hO5bxrVhmz7wMm+n
	uc=
X-Received: by 2002:a05:6830:411a:b0:862:9deb:85c1 with SMTP id 46e09a7af769-8661cc5097dmr303192a34.14.1797379424286;
        Tue, 15 Dec 2026 16:03:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:10 -0700
Subject: [PATCH v5 11/16] dmaengine: virt-dma: share the DMAengine
 synchronization callback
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-11-71b695390a7b@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.li@oss.nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>
X-Mailer: b4 0.17-dev

Several virt-dma drivers implement device_synchronize with a wrapper that
only converts the DMA channel and calls vchan_synchronize(). Provide
vchan_dma_synchronize() with the DMAengine callback signature so these
drivers can assign it directly.

Use it in the next patch to wait for sun6i callbacks after stopping the
channel and preventing further completions.

Suggested-by: Frank Li <Frank.li@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com> # hsu, idma64, virt-dma
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com> # stm32, virt-dma
Reviewed-by: Keguang Zhang <keguang.zhang@gmail.com> # loongson1, virt-dma
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..6329c58f285a 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -250,4 +250,19 @@ static inline void vchan_synchronize(struct virt_dma_chan *vc)
 	vchan_dma_desc_free_list(vc, &head);
 }
 
+/**
+ * vchan_dma_synchronize - DMAengine callback to synchronize a virtual channel
+ * @chan: DMA channel to synchronize
+ *
+ * Use as device_synchronize when device_terminate_all has stopped the channel
+ * and prevented new callbacks from being scheduled. This waits for callbacks
+ * and frees terminated descriptors through vchan_synchronize().
+ *
+ * Context: non-atomic context, with no locks held that callbacks need.
+ */
+static inline void vchan_dma_synchronize(struct dma_chan *chan)
+{
+	vchan_synchronize(to_virt_chan(chan));
+}
+
 #endif

-- 
2.53.0

