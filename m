Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665951;
	b=x1gGFQb0jGqAQw6zdb5crN28CM9lvg/gdZVhoBOT3MjddLEWD0uVw+/U1bg44Mw/5TFc
	 2L3r/F9Jnc3836NhHV8BHPIIefJUnRTqFnyL8Wxo/JSKnkMNTJUDcpZrnBYzjYl2Pdufg
	 NyCzYP9U4cy1RdupmZQVUodBrRMCdsVwbVemk3tl7bxuu9cryB3xt8qROrUp+uEzEtUGm
	 IgRlk7QVu5PNm0yRfTM/sHeXVYy4QWb+4XUSIbXSKbEK/NYMcdQGUYzuBwimxpyE6Nt9z
	 NsdMa8QOsqiZ8CTJoWAly8srCzan5RCSGz0a7ZQ60zUfJF/1TRk1q4OJ2MpQfMlS+jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665951;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=gK83FtVLEROqIAg9UG9gCLU5pVBfoxsg77XSr+0WyyE=;
	b=PDEQ4LxBp24CCqmro1zal/cr/ZlddlWVL8J5dQX6ksdTgsQ90X98vI24/SvjWU+QMXFN
	 XKmKxvRm8sz3p37wTQ6CH+ei5YIp5EzMH8DYX0Sm/U17O/r0mvuoHDmw29fabeJ/jEXwN
	 HeCjm1e3WMZzckg+2zB0DcMyXEgKgaKKuWLdlf6UIMuqRXlQnLKUqUKL/kKcamc3kI8B0
	 fMDfApqNspHIE+2SaWFSqlY8EkDIqz5AlfMrSx9i5YNLDeUPog96GrCswGx9WpPsZQu4e
	 HHOGk6xQM2xRfl9rN/uS8UHtR6IvmCehlpRyWmCG5tgLn4feAgmKQlZNWJ7ZQ4n7O2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkdJh4h4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED96606A680;
	Mon,  7 Dec 2026 17:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkdJh4h4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29AD51F00936;
	Mon,  7 Dec 2026 17:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665951;
	bh=gK83FtVLEROqIAg9UG9gCLU5pVBfoxsg77XSr+0WyyE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YkdJh4h4UiippoSRQOmwxv8DljC6KWpnqFOmeQ4z3Nyeg4lkQ29bC75J5V4mrv2LK
	 OvIWQ1HQM4tabmIuixByVdhHbirEdfeKJErur+IQKiZseZ9zdq1ovP+rfZsCTTvj21
	 l055r4Vh2BdlkF6b9CQSdEeaAtKTtahFOcz4ZjZ5Rc1OBf0UovAk5YZixiv+3HoAn3
	 2d60m4LPD8rs6MeERWGv4Z7MNv/k7MY7X3UgVH8+kA49UY2R30e93i7AhO/Q+WvP4V
	 r/xExL1mut42aysozR19sOtRt2rLJkdnJO0lWlyVztL/HaP0fIrn7qTu2zfHk2R15+
	 yif2DkauSZyCA==
From: Chen-Yu Tsai <wens@kernel.org>
To: Yang Siyuan <hsyysy@163.com>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261117094551.13555-1-hsyysy@163.com>
References: <20261117092024.12163-1-hsyysy@163.com>
 <20261117094551.13555-1-hsyysy@163.com>
Subject: Re: [PATCH v2] arm64: dts: allwinner: rg35xx: keep RTL8821CS
 powered during suspend
Message-Id: <179666594992.1978496.10029909559444598355.b4-ty@kernel.org>
Date: Tue, 08 Dec 2026 01:52:29 +0800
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
X-Mailer: b4 0.14.2

On Tue, 17 Nov 2026 17:45:51 +0800, Yang Siyuan wrote:
> The RTL8821CS SDIO WiFi on the RG35XX Plus/SP is soldered and powered by
> CLDO4.  rtw88's SDIO suspend callback asks the MMC host to keep power
> during system suspend:
> 
>     rtw88_8821cs mmc1:0001:1: Failed to host PM flag MMC_PM_KEEP_POWER
> 
> sdio_set_host_pm_flags() only accepts MMC_PM_KEEP_POWER when the host's
> pm_caps contains it, and mmc_of_parse() sets that flag from the
> "keep-power-in-suspend" DT property.  Without it, the first s2idle
> suspend aborts with -EINVAL before the system can enter suspend.
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/1] arm64: dts: allwinner: rg35xx: keep RTL8821CS powered during suspend
      https://git.kernel.org/sunxi/linux/c/2a36207d0e7b

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>

