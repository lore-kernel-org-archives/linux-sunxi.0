Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734390;
	b=vi5KltSCA6MaJMNB6WAb16P327S/MrBFzrt2gy8Y65hxO+uiKNRSvk6NP8ApbQ9F5ooj
	 9drTJz18tzudzEJ1WmeZd9P9tZodfZvK6XA0wcBQnpusv+4nYwP000o71tpSQxkhzAmDY
	 PAGNcSGi9SIkvpAUGt9wFdVVL49hhYgX/4hrp6WRE4GFb/maMrYXsqRHElsuWHlf0lXcA
	 qOkOgIeoVSOefvrOr3XukLTjNDGA+CF8nNLUAfLv2h5FN+EbmlmdoLYLTW4lWAC9S5h+p
	 wM2uPNFm3my7onRzsZAJ6LPcVMrwyFdPDuftyWUzjeJ3/hVUb26YhsL4FOpDyK96MtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nEXqQpswP4cY/p+k72fDJYsXCNzTqy485jJ/FB8V5dA=;
	b=s5pMFlyRXPf/NpNDpbuTE654C58w30RKzBtarzdyIQxiljclddEgiU1f8XLEwd1qPQ5B
	 8vx9WjCu1phQIoCRmhdTCuxXPyKZw4dcXVfLxp0utZM13SGFhBbpPHKZn8D1LWtSTMYZz
	 x3rMRZomwU7ebqNNcAxajCJW5A0hpZcQlJZzXlUm+r/0doWKpZSVvsHBpJVaPE2z/bPdC
	 bChckdJkJ0elIefIbW8vP3YipimpDecrdTcCGNIVkUJLBI7iIg1o8mb7W8Jdr46P1fDmH
	 JOqIADHmOE4CGLfQaqH+pI0wXLaNV++mT75CkdX6CrUujJ6KmO76aXb+H2AADfoJnXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9iyhNHJ;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A7E606A334
	for <linux-sunxi@lists.linux.dev>; Tue,  8 Dec 2026 12:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A7E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9iyhNHJ
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7328211c88.1
        for <linux-sunxi@lists.linux.dev>; Tue, 08 Dec 2026 04:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734389; x=1797339189; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nEXqQpswP4cY/p+k72fDJYsXCNzTqy485jJ/FB8V5dA=;
        b=k9iyhNHJp1R3YCkK8GxBZwTDMVSgjsDcCkeFx2yt1qWMBxoqwm/1Vm6dHsPgcnDL6B
         rja3tJaU8QGJT2gpbmNs0nAPISpSExOvqH1HJRi3U1GVpbpQDFwnZPnkk3hZ4Dyce2E4
         GkNVjLEPWRfiqziLlzdX80Nz2uBU/9dxxx363nhOiFpOXQbnaOZwb0HNi2hWbbZSUtTR
         Fb7SBzoZclfzFOT3Nt0BMPPYh+Udxi2qtwsHOyvYN6K7Gm2VW3e2XP6nMbQogziLLSy2
         b3JU24VmqqeQ1HSsApve44zOIwtYq0eiPOYE2sCEqouHWJKhHnpRWjRUrecTyyGMB71G
         TdHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734389; x=1797339189;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nEXqQpswP4cY/p+k72fDJYsXCNzTqy485jJ/FB8V5dA=;
        b=W4fu9z7x5Zh3jb8khuOUV6Au8QRac9hkT39xAz8TS75W+M906FcVAqc+2MnZx41StZ
         NbKtuLgnzoOP4iuxg32faa5ZgaDxWB/yoHcVTiMXncXdXd9Jsn5Xp+SSp9Zj3h+Sa/5B
         da2HUNDp6nWO/jN+jgc63kNBmdmPO58U1Xx4TlBrXBBS59oNwwr7Mrt5rWCQmCkVG7XU
         NoAYQ4lmhwBBkY//EhX3lUfuUgLpevgBHd5jnuHc12ggmZkEQRDmrspty7iZ/B2VsnvW
         mYEtdgChuq9njNK3qmAr2zjkeZgy1QtSGdDAHf8xPAKf3jk+2jLcoy59vJjCGDICWRKP
         7LfA==
X-Forwarded-Encrypted: i=1; AL+hErHvlBwoPELul65wbpG/xtOLkGsenwsOCBXtjJXsjUO6Z4lHii5R8giZ22BqnvTbSw3NkhKZ3/uYP9Rr7w==@lists.linux.dev
X-Gm-Message-State: APuU4Z+VfSYZQvMl84qu6M7l5Pt0ytX7Q9tyXiTfDv8PRphSgaToJYYo
	Ufq6w3YtaLHi7dIuBR6ZTIz3f/M+kOMPG4hh6kjXoUPKfyfVMQIu32zV
X-Gm-Gg: AZFdTZdoiDkitee6fsyFwvtwTcsNZSo6ZqKFpvyhtvUidrq1ENsnaiWMNLG3LSc2sU6
	QtuIv3fppsPSRl9+q/NIjzDZ2pzY/1CISgej7SVrHu4Oo8jzXgwFAJSeY5ERvyWIz9DLYYGt1Tt
	zx+z2unkJLWdtsMsPf/Q63LC7R9DBkV93y+piOnN6sLTS8xqSdyDlHcRJ4MT7D2SCCQlVvYdHM3
	OmRPfApGYt+Q5VB3LkoXZxTgUrCg81cd0mCFJU7v+yNysWgQ3GdWom92X9moEbJrSdlcykW7GEZ
	p4WkiInWaDERjyLDJ5FiscRsOUeeXaVZPWBJS8ZpbrgFIugUE0I1G2vb6m93ux3EiU4Uh89nOax
	+izgOS2c7xOs7nO/Fo7Fovfd2RrK2FhfCY2Hm0/+Gfo9A7zk2c+pMAlmc5+Kq4Em5/wBuTFYDRb
	Sfdyl32JavZZsifa3K2VdkqZ57Xu/a7SAXY0Ws0QlSLM3zXhdG+V4SkF3DUgyRL8V3sebNoFpFK
	a2MSlIkmQpKcF8ModvLjMlL7okVskxLSm4FJBb7BrltAEFRqlU/xqcBvG7Vwu/GJ6qr7g5NbEBq
	0qvWdFmhZb2xaBDoZL0u3kQP9Cm2EdMsxDIfv5zUkSZtBvhUtkIxCYm1xDufqGKmQlhN+Ah/++w
	6vb9MVAiupKng6iR+E9qlY6upNeOfzMDcyuLHpm18r1//7K1qXTby1AKhiWBALXs6+mXYOg==
X-Received: by 2002:a05:7022:f50c:b0:1b2:42db:8a1d with SMTP id a92af1059eb24-1b5e09740d4mr9291515c88.29.1796734389098;
        Tue, 08 Dec 2026 04:53:09 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:414c:837c:494c:f447])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm44886874c88.4.2026.12.08.04.53.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:53:08 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 06/14] phy: allwinner: Add Allwinner A733 USB 2.0 PHY driver
Date: Tue,  8 Dec 2026 09:52:50 -0300
Message-ID: <20261208125251.2004506-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130053428.253765-7-alastair@d-silva.org>
References: <20261130053428.253765-1-alastair@d-silva.org> <20261130053428.253765-7-alastair@d-silva.org>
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

Hi Alastair,

On Mon, Nov 30, 2026 at 04:34:01PM +1100, Alastair D'Silva wrote:
> +	val = readl(u2phy->base + PHY_USB2_PHYCTL);
> +	val |= OTGDISABLE | VBUSVLDEXT;
> +	val &= ~SIDDQ;
> +	writel(val, u2phy->base + PHY_USB2_PHYCTL);

I found a possible reset ordering issue here. In v2,
sun60i_combophy_usb3_bgr_enable() releases USB3P1_USB2P0_PHY_RSTN
during the combophy probe, before sun60i_u2phy_init() clears SIDDQ.

On one of my Cubie A7Z boards, my local driver with the same ordering
consistently fails the DWC3 soft reset. I replayed the relevant v2
register sequence through /dev/mem on my 7.3-rc6 lab kernel, including
SERDES_USB3P1_BGR = 0x00330033, usb2-u3-utmi enabled and the
phy_calibrate() handover after the probe. In 3/3 runs, DWC3 probed
without -110, but the high-speed hub appeared as a full-speed device,
failed enumeration, and xHCI died shortly afterwards:

    usb 3-1: new full-speed USB device number 2 using xhci-hcd
    xhci-hcd xhci-hcd.3.auto: xHCI host not responding to stop endpoint command
    xhci-hcd xhci-hcd.3.auto: xHCI host controller not responding, assume dead

With the same sequence plus a 100 us pulse on
USB3P1_USB2P0_PHY_RSTN after clearing SIDDQ, 3/3 runs enumerated
the hub at high speed, along with the FT232R and USB touchscreen
(222a:0001). This was a register replay on my kernel, not a test of
your series.

I have access to two Cubie A7Z boards, both revision v1.11, running
the same kernel and DT. One consistently fails without the reset
pulse, while the other works without it. I haven't established the
underlying mechanism.

Could the USB2 PHY reset be released after clearing SIDDQ, or pulsed
at the end of sun60i_u2phy_init()? I'm using J4 for a USB touchscreen
and can test your v3 on the affected board and provide a Tested-by.

Thanks,
Vinicius
