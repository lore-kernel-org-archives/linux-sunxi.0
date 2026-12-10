Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931412;
	b=VxGn4MIFatzNFWeQer5xj2BA+Q8uWXKpTNk4TQ8GeiCeBzFdkHAjeadEBRuRMq0EuTGo
	 BBNFJSgNBy2W1INHk3F4DY+4WYIfcKgTLxC76grL7Do06+6HiPBVlPuw92SoNrYJK0bsw
	 ulZTWocBy7nJU5MqR0XVsk7Jlie04oxIbLKUsnLixzd1IVEKuKWlhduCeMqTKBipfZ6iJ
	 /CLxYvCmitMr7+N4dsYuK41lu4puxx0XGZUjDjLDpxDTKycxqz0EpQPfMWRsoqPXdwsgj
	 SxY+atrswdp/0UaGV7lyRGcA7qwsCqlkhqWsezDMt8PxwWefOa3mFiTpUHCOiieWqfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
	b=OmF9VxHsQ/j1NJtvZ7u89awNeJLYcoP0HGrs4PXMuwTS06xx8/9mvfR9QxKbiuv6o/x3
	 bC519wErA6Pac4zukg1KmrrCiNbkF+zyyDrivinTbu/giJ3DA8pUum+x44GYkKzZLFSpU
	 cJUyXF3u0Pxv0F2G4KXmcrzH2huvYPrEMltQBpoR8Pq+/8VWMiJJ9mnyAHz24Qu/eZpeO
	 kpCkq9ObhjDV4VeGvT229Es/oOXckPbQOlLHXsKkOB7TO0komTiEaUTke6y+sCpQ7rMYR
	 43clkB0ybQt8ZQyqEqgnSJT2EEdUQN7GAUxPpELPMjO+TPSXVn7YuGbeAmo8T1dagNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEfqQbA+;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AE5606A329
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 19:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04AE5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEfqQbA+
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so1600705e9.0
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931410; x=1797536210; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
        b=IEfqQbA+eBLblAM/jMm7/jVXixmWKc+QMPL+kbnMC7JKiNTHWvFeb2OICMY6Xwh1lY
         eqebIXVvYK6Ea2h6KFRECkjZDAnPTxujyFWMaUUzw7vcr3VSF6Hjlkxu9nTKgAa8OCTK
         pv0TaUb4hhmo0/43DDbCV3PKRhB6jopR0B2ASdfeZTg9wCd17Wu45VQeFBG1WYur4SOL
         4mXOPCoTkSxQQ3q+tHpXp0dX9c0h/tOdUWtLA0KLq0z1UYP3pIE9dtx3GzDMmh8agQkb
         dSRRcdQ3MiZZ8rTQPweZ9tPUDJyyVuilNGmOgnvGxWZnuwkk4rtlthziN/JRQz0W9rIa
         njkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931410; x=1797536210;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
        b=Sl3FRouL+vqctwkVFGPBDVCV89cwRaoSVRtq3i8VBfhgDjvXcaQPbTWgRUXPjrVguC
         js+18luoYSY73H0WpyjaD/LzGFPLU1+99PLutMfT7BWdHRgh5G30iMT9u2zYkXYJn4zz
         isLJcVz5NwWa6Yf/+qcfpFLsOqaRMlwNDbAffPKF0D8KDw3712ukhm8Bkmquk2OVXOPV
         kJW4KiEvznBjibJSiyJBYkvxyhuFP05EWkOdE+3B85BECdy10NuRTWRZ98GdtEzj7iW/
         jCrs4wIIN/5jImFAxPb3fYw3RwH9HtXbfue8ZTcWi6Lz5N2+YqEiHyKISO+imdfW+yI5
         SwPw==
X-Forwarded-Encrypted: i=1; AL+hErHLkS+bNvXhQUusBjYJyJB1aQe4Sb8ov+sq/tPdpKEqF3jzVxBYYQwBMkurKXcCn7X/9XoxaAvf9A3HmQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/h8VEnD9QsE4r3H+Y+hkQ+I0Ty+MQD86ZnLdFBvO1vPRT9qfvM
	PmEsrHuhSfBZ+Gpx74t+hvWGY7lFA4SEDdY+jArCbXw9FJ2ApolXtXAA
X-Gm-Gg: AZFdTZdix4M8HpLnu+RxgYbZ5id1Mz71nJLkffDisD1iOeJ+vqJNh+NVkDrVPcmfxk1
	47YbdrG9aHo6tZDymjv8+wv28n3yO/z/doRZ9JO2OYwAcPkkCspgT9yC2xkXHGCox6KRWA4g6yR
	5eebW64ZDb4aw1hwtAvOGxjLWD9QMQ2NKPhMzMtFqVGF25JTPt1txGUuabegllZBBTvrXRgWQ85
	VDdRVPRaZ774Waa6xJL+dfesZfZPYXWoflxWXnxnYn0jQ0fh7f2AQCVR3T/DoHkn/ymy9whUEq7
	acbO2JvGCSFnULxY6rStMCOPqTG/DsC5kHM+kkmNOpkqGMO4qHWm1yRRwqgQ13hl5ha9iprDbBz
	PN7fFmWL4GbqBiAacHzw0vubediioIQdxaA3QHz5RSDl6V96pKHiprUg2NZIz31ElmA1p0NhI/B
	ANiz86Gemw/wHSAKaH2/LkbWHKoPpGpuJCPDHV/gmGIRMJMNoZv1IVgWu3f6MqyDnUgYFrRBmP/
	rkvxsj2Af/zbH7ekiAXfEhYVvMcXpa41UMdY0qVYWFPHWl10Cskszhc1yIuvodBntMRewD8Gx4R
	VS+rRlX85Se6N8HlG04HElJHD+ROIswZ/NmDjOhX5TQxw2ZBDbncMTpJrgr9iqIqT5ksIqvXW3l
	6MwQWL/ETx3bMHtEadUS6TrZKjYYzVEbw0cGn/6D+Gi5f2uCfanSzj6SGebdNss8Mpk8XEafJsJ
	61vDcgsHGvuuAlApu5AmXMpjOhp1IRs3ZQUprZyxzwuiMYOqsEDj94slrDBC8x2UZr8deDLq9eH
	meR/yTf5Fowj/efBrsrtwBx4uRerZoQSbp0JXPgeVvQk2HhfHa5y/Dka8f7MuIeAw==
X-Received: by 2002:a05:600c:8715:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bc27a152f5mr7136875e9.16.1796931409916;
        Thu, 10 Dec 2026 11:36:49 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27f2b355sm5177855e9.9.2026.12.10.11.36.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:36:49 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?= <kwilczynski@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Vinod Koul <vkoul@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Lee Jones <lee@kernel.org>,
 Alastair D'Silva <alastair@d-silva.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Enzo Adriano <enzo.adriano.code@gmail.com>, devicetree@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alastair D'Silva <alastair@d-silva.org>
Subject:
 Re: [PATCH v2 4/9] PCI: sunxi: Add Allwinner A733 DesignWare PCIe host
 controller driver
Date: Thu, 10 Dec 2026 20:36:48 +0100
Message-ID: <nXbeYcJ3QgSiJr27JuaJKg@gmail.com>
In-Reply-To: <20261130052450.177136-5-alastair@d-silva.org>
References:
 <20261130052450.177136-1-alastair@d-silva.org>
 <20261130052450.177136-5-alastair@d-silva.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi Alastair,

On Mon, Nov 30, 2026 at 04:24:45PM +1100, Alastair D'Silva wrote:
> Add a DesignWare PCIe Root Complex glue driver for Allwinner A733
> (sun60i) SoCs using dw_pcie_host_init().

a few comments on top of what Bjorn and Rob already said. With the
SerDes node from my reply to 2/9, the syscon goes away from this driver
too.

> +config PCIE_SUNXI
> +	tristate "Allwinner A733 (sun60i) PCIe host controller"

The driver provides an INTx irqchip, which can't be safely removed.
Other DWC drivers with one (pcie-dw-rockchip, pcie-uniphier) are bool
and use builtin_platform_driver() without .remove.

> +#define SERDES_PCIE_ITS_TAGT_DEFAULT	0x00000345

This is the reset value, and MSIs work without writing it, so it can
go.

> +#define PCIE_APP_CLK_CTRL		0x0800

The BSP never writes this register. Where do these bits come from?

> +#define PCIE_DEVICE_TYPE_RC		BIT(6)

I'd write the whole register in the init callback, with the device
type set to Root Port and LTSSM disabled, so the link can't start
training before the host is set up.

> +enum sunxi_pcie_clk_id {
> +	CLK_ID_AUX,
> +	CLK_ID_SLV,
> +	CLK_ID_MSTR,

These are the ITS clock and reset. They are needed: without the clock,
every read an endpoint does times out. The DWC binding doesn't allow
"its" as a name, so I used "pcie_inbound_axi" for the clock (like
i.MX6SX) and "mstr" for the reset.

> +static void sunxi_pcie_app_irq_handler(struct irq_desc *desc)

The INTx bits in SII_INT_STAS0 latch the Assert_INTx and Deassert_INTx
messages, they don't show whether the INTx is still asserted. If it
stays asserted, no new message comes and the interrupt is lost. The
driver has to track the level from both messages and retrigger the
interrupt on unmask while the INTx is still asserted.

The Root Port's own events (AER, PME, link bandwidth) come on the same
interrupt. The Root Port has no MSI capability with the DWC MSI
controller, so the port services use INTA, and these events need to be
handled as INTA too.

> +	irq_set_chained_handler_and_data(irq, sunxi_pcie_app_irq_handler,
> +					 sunxi);

Please install the handler in .init and remove it in .deinit.

The BSP DT also lists the eDMA interrupts (SPI 136-143). Without them
dw_pcie_host_init() prints "Invalid eDMA IRQs found", so please add them
to the binding as "dma0" to "dma7".

> +	/* Enable AXI completion timeout response and clear coherency regs */

The BSP doesn't do this. If it's needed, please explain why in the
commit message.

The Root Port also has a VPD capability with nothing behind it, so
"lspci -vv" makes the kernel print "VPD access failed". Calling
dw_pcie_remove_capability(pci, PCI_CAP_ID_VPD) in .init fixes that.

> +static bool sunxi_pcie_link_up(struct dw_pcie *pci)

The manual marks these bits as write 1 to clear, so they probably stay
set after the link goes down. The default dw_pcie_link_up() is fine,
please drop this.

> +static int sunxi_pcie_start_link(struct dw_pcie *pci)
[...]
> +		gpiod_set_value_cansleep(sunxi->rst_gpio, 0);
> +		msleep(PCIE_RESET_CONFIG_WAIT_MS);

PERST# doesn't belong in .start_link(), and dw_pcie_wait_for_link()
already waits PCIE_RESET_CONFIG_WAIT_MS.

As Rob said, PERST#, the PHY and the slot supply belong in the Root
Port node. I'd move the whole power up sequence (supply, clocks,
resets, PHY, PERST#) into .init and the power down into .deinit. Then
the core handles the error paths, and suspend/resume only needs
dw_pcie_suspend_noirq() and dw_pcie_resume_noirq(). Note that the PHY
needs the power-up reset deasserted and the aux clock on before
phy_power_on().

> +	dma-ranges = <0x03000000 0x0 0x40000000 0x0 0x40000000 0x3 0xc0000000>;

(from 5/9) The BSP has no dma-ranges here. Where does this come from?
My version runs fine without it.

Best regards,
Jernej



