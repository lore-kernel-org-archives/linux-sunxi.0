Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247625;
	b=Tyq7WLOFTcS8kDpmXdFlSP2zWE19TWV/FO7DL+RFXss8Zm9zp3zwzTGeAK/ARXM7unwG
	 aZIU+KpWPBQN2IMFj+aTHagPMnbspoKTa0ijhzStsPeigqmfKVd3HeY7RfmXcVJmyBV7T
	 4wA9fWLp/nRJ0zYMpZlnT/tj1wR71fKFeSG68j3gomhg83uExDS7cU/c0HKwKn5AwqyAN
	 K1NqZ2q5ZwuJo4ZEF+eg7u2pCB4pv5VFBlo+hLU2FXjWjs7fUducVxHTmnK2M/6sWPth8
	 58v0MeQG7dTeVL5UDA9hRCEvGA9QGs6dd3OCAV6S3wdCC+hGBFdx8EEwc32VdBhk1fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a3gn2EbNEgIDhv7PIT2sXJe/5qpbjWZufT+L8Km/Tqg=;
	b=tzpsctwq86t/wBNzasvO+imihK1pRQQ9AXz+NPF15uMp2i6Mu1UeDgnVPhYbeqE8di2Q
	 GjcFtJTNeMesXaITPGByiL10Pgfg58vk4T+bm3bOdjnUqOx/TRBSxIoTBTNDaaNtdK1S4
	 KNVT2NmLFYlQf3AeDypqMZmuLAZJcXyhxzbXkq/b7QCu1SAVGs1egJzliCB2muYFKbpqV
	 VshJya4GTEwjK+8JY93rfRhSGMiZe69roanik5MfwR/nk/LpzL0RTuJOV33wuYsHExePv
	 wzl8KRvE8lpa9voAt610ZjLU2zvcUnrdGi9NbfuRXsIJeFmyGVC0Ryr11Tvbvs+4mMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+UjTvWp;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DFF606A32C
	for <linux-sunxi@lists.linux.dev>; Wed,  2 Dec 2026 21:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6DFF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+UjTvWp
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2942711f8f.0
        for <linux-sunxi@lists.linux.dev>; Wed, 02 Dec 2026 13:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796247623; x=1796852423; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a3gn2EbNEgIDhv7PIT2sXJe/5qpbjWZufT+L8Km/Tqg=;
        b=Q+UjTvWpwv0r8YbT3pun8yrYoXqslMB2Vs5ZhP/t0yEoz0q+etyCTJC9ReI0kBkauT
         pv+wImQMtfIiA9zNhmpRGJVCOj4YJf/fJzrIoa7CXtDuSsg0DT9k6/QYz9WJfLHtcOZk
         akg2jdMI4Kx90i7mx0eujcLlFfGGM0w8bUFx+BwgKwnSJlY2VeSqe4f1r4VLUrzykeZE
         NJgPHMp2RxQqOqCKurZ/i9VUSkvrJwYcBILhqYAbwKhs7nWAQAz19eZfzlWXAQ75mvdc
         POJv6hG2i0/Iuye3ZiqxXRmEBpu4XoUsFFCSw0LdHkr5/o4eu2a6Y9PFklkmttdMJ47D
         rOzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247623; x=1796852423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a3gn2EbNEgIDhv7PIT2sXJe/5qpbjWZufT+L8Km/Tqg=;
        b=LEqN3aAcvvKC/oQ28RkFMNFA/7ZKAEU84CB1qIosjKCLpQYxhwqcruoLvbkTK3uGLL
         E98FVz2oCVAp4NwcNJUqp7ynQ8gUhxd0IkPC+2T5W52l65zg9pjcgjg77U1K74q0oa6B
         jn/cFr1PbvIvZypQhA4G6Db+fOM0n6V8AeWbRbbzVsQzBgzU0VNLgs/vyihawuQHnDKq
         TscEQWEc97Z6jHHkhQ+oV8T13sEXN+mZ31kFrn7YfKObGSllB4Eo+2Y6JYOKtJfY4pUI
         CK8Br3npZsGLuOCT+6v2tt8BGVQ7ns4+MO3n+IUQZHT4PCPSXXYxmO5axCRaBbm5wMBt
         w0rQ==
X-Forwarded-Encrypted: i=1; AL+hErFJKGno47qmO4nUoHy8evvdu3kOURl2q8UGgByfsF0e7K2JYxZrWR9Nfysy6rsD98PoCIqJ4NoqMOqqFg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/MKy2s77DIRiGTjSJq6xvEJpxEDbe2OrTaJlDN0pxf8NBTa9Wt
	vWkJLVYQjuEZ2+9UYeQye0F1314R90PytPzZ5tnA3JszUX6j6ez5TVvJ
X-Gm-Gg: AZFdTZfdqtQiNGSfZpSfEk3a8xaP144LYaWiP3kLdcSrMVxaldXS1C61ZkKvcOw9Qzg
	J2L4MmYqvOY2w1ezjXHtA+kzgL+HCFBUoOEDXjrPc8FL3C0wc9rPAyYD4OcFmP213NRiGn2UCGz
	AK6eGqEzEv7aZvwi+aBHbBlHqIOLlVHZjtXh9PioxIz18aqdKx+ImnvD94y6jNoAX4YYaRnsihC
	UhldhXP9ikfio//fU7+N1d4xjSpJ0R3GhP8libp3mB92ahwIIU3kOe9u+aR1o9zp7r0TKNWGPSM
	anlLcjKyiKrbkvb25nPcj+dmPIbfVQ2Pnbe22FzA4HG5b7bMiMA9BE0pNCHEY0RD1aEh3Ym6206
	yjSqQhjyUulWHSiDn//Wgni5u8f2U713N8eqw8A1D3smbw4IOvxxlWaK3iZ/YOT4IlkSXtnT24A
	E8ytui+MM4f8tsc8klHYc2RgxZNx/XTK9Sl2D15ICDakgvwemaLIxtOyxjzrsjxaH8iUimRNNtc
	C48cahyGTbEY9vG07l1hNFWdpyyAs6X7pBxNFo9xgZTQe4KUv9Tfg3GYXsDL0591j8P05Q9fgLm
	FVILJh9xHuayrpCaakeWQyKksKJxdt/YWSfBp+h2PLsi7heH6qgXuuJgD/qea4wohlu/RQ4PLaE
	8NBKbMLFAG6pKJiUQ2LlylOyw3Gk/kdEdEMhTTcRUnaqonnVQRrqucOI9+wQ8p5u8VIJ484KKBF
	/X1Fftg5v1ajwa
X-Received: by 2002:a05:6000:4b1e:b0:493:2eb8:e7fb with SMTP id ffacd0b85a97d-4abb6930039mr73770325f8f.41.1796247623128;
        Wed, 02 Dec 2026 13:40:23 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b2c9sm82276990f8f.31.2026.12.02.13.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:40:22 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Maxime Ripard <mripard@kernel.org>,
	Frank Oltmanns <frank@oltmanns.dev>,
	linux-clk@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: sunxi-ng: nkm: use div64_ul() for the rate divisions
Date: Wed,  2 Dec 2026 22:40:20 +0100
Message-ID: <20261202214021.3034412-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261118162237.1664352-1-romain.tisserand@gmail.com>
References: <20261118162237.1664352-1-romain.tisserand@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Gentle ping on this follow-up to e9d9dae0d248 ("clk: sunxi-ng: nkm:
avoid 32-bit overflow in rate calculations"), now in sunxi clk-for-7.5.
It still applies as is on sunxi/for-next.

Thanks,
Romain
