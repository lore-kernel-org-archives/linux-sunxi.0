Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798475716;
	b=QLKvzPRWW1bQrux2+Q1ZofKHYnq9xTvsQMzb0KqU5RJXtBAV4VU9AoThhbG9iW98wLwO
	 IQnaSzDmUqzfJPtxM7dBZgYq3AY16/V64EM3IVlkb4HL7kIaroMEwJ8E+BORUjrPIt2AJ
	 TnQQoyOvu1Us57x0ANfvGBfISBMBIKN7yAWG/1fFp9wK2UprndSUgYOpedDKcEBnnp8x0
	 cXT3/tGXpIGpkUUlz1FyAWo/SIqZMJGwUxgG4r9XuHd+L+/WNFqfxRMhpaF+a2dHxKUSg
	 dZntK0199QhEk+nzcmDkQbMfSePVTNssrHTVBLNnxN/S+ImfCMwn6SGYt1hQI1zBMzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nAoFyR9Vi4w9khgYbB8sJuSp7yR9gDXRDj/Kx6n2XKA=;
	b=GS21rzmTaQFV0YB8QOWV6npyz8ZSs0r7u6x5l/4IRYRkfWOo43C0Gk8N1LSSTrR38vtY
	 XYw3mJ1CIjoSWGa0Z94Zc/N9f01fykPJhZ4Dz/ZUIEObU/9G+tFkmh/VPpuBhSYidVKLs
	 XJBs1bmQw1kk0mY5X1EbcvTak8JbB9i8MDlnSMAcWKkfxjLKJuAhejkYi2UVMLAgafory
	 acJdUPQVnECyPL0OK2KqFVAJhnaRD5ddv1Ncj5sgTk70dbWRYyHQON6itCCo/95FT3KiK
	 Y+nChnpKCM/dZv0VqlQSc9zuXttZ8Kx8h3uXBsSPFOuZlV6AtjukqdrvUUBFjfwgQaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I35OgT00;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF8A4606A31F
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 16:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF8A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I35OgT00
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-865e37abe77so3727628a34.2
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 08:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798475715; cv=none;
        d=google.com; s=arc-20260327;
        b=eUpdI91kbIJ1JS8cvZGBq00qD5PgqlhkzmpF5rLNQS17g+Kke1+ocLVTeAMsKTY0Pj
         pfM/ofB8C3hl0CT6mcPBDZOqChWIV4z1DFYCKENGx35i1ncYBPw89+E/TCB/ylgsa2zj
         wgiDQEZIvokUuwdvQ2qanxpqooePzA25KdP1cpxC9iKgWmxIfTsjBXLqz9Hq/GY8wziF
         7lS4wUAbqUQgiFjBqfzFWpALjTqIFsg7GcJt+jN1QpHwNydXmDDOHUo82z+anvQxJtgt
         HMbC5eB6C4WPS30PHIwnkJ30sWn77bTQyzBritVVjJym5HjeEW3PphVjOG28jRtFiG4I
         w6yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nAoFyR9Vi4w9khgYbB8sJuSp7yR9gDXRDj/Kx6n2XKA=;
        fh=UWaJKAGhQE9ZgruQx693/BPqa9g3gjAF6+KU4rXIRWM=;
        b=OyLFr4MXW9vlPzzAI3iY9rklHqCdh7hv/ZzxpFx10ayRIUCjVaVtF3GAkkFLuymHl5
         4FkAiQWet60vovVs2nf8PTYcD5Srily5XilHLSYoiTk14YDx/i4UPluTZB7mzCYGlCP4
         JDvgcNAWNw9q8CI8J2Jmkyhy9dBevWENGr+mnNnl/28DdE2Pcj6DLXbZRs6RdoeQpNqW
         5JYoTv+5zFtuIEFVNPjKy9EmPtW7NBsiHk9MNUM8vx19Gc1hXKcHEXJ8btGeJGDSKN+/
         vKbJ0m+5q312wbortjVuWKbbymEwASiUftFwi99YvfgVIIYQ+ZI/SkAxSNkIon/o3QWa
         YjrA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798475715; x=1799080515; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nAoFyR9Vi4w9khgYbB8sJuSp7yR9gDXRDj/Kx6n2XKA=;
        b=I35OgT005YgqfPsRKgRMaQ4peX02dzGjNbjSWixz7RXt7h1h6ypLVj62A/2hTy+RHb
         VAqaxJADQ+Q6WOeRoO2JxrYtUhHUfFnItq8QWL09RVqfItsKdf/g9LZFoM22+qVfPioA
         yojX+wvWrixh3WZXaidWgFz/ezHF7YHs5OUlPbJLMPrramJ+apBMumhN77MdmSK/g6ok
         9QO4zNxzCJNqqHLrBeA6R8Vbte7B/bigNZ6YXp+CwqFFQmX83D24AgY1a8ubbz3GoNQd
         kOThz+eke+wU+ZTcO/bBIBKL5arqutYQ8WVADFou2Se/++wq1dWnrSxg4swZxv8ba9Di
         H/wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798475715; x=1799080515;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nAoFyR9Vi4w9khgYbB8sJuSp7yR9gDXRDj/Kx6n2XKA=;
        b=vmtFKG/61f+bUBKrPnVrjtsYai/qQsXmQo8f3GRxrWEVp2E20nt48Gr0MFWysiMRld
         yhv6M+SnI14nM5ulzCG7XYBoT6msFl1tR+BTWwbyoj/SIdbmr4x390q1Qz15smStUPOt
         SJZS/qZaudCkM/2zmfZ+LCGDHfNUE5J6Lb22yqAaVpOZRzC5k9Jq6H0xmNIERoOr25Sj
         QdfAj9Iz+jmjOE1aJXH7+rWcJo/Z12UPB4DmgWummrN06US5TDJCs42Lc/P6DrQUihh8
         Ws2u/fT4j9Q5JLQ2teav4zgcE0dEIuCxbxhxyRSESj1rSa9DAtZcRwqrLZxkFZjiWRVR
         600w==
X-Forwarded-Encrypted: i=1; AL+hErE2plfcC9SyGp3V/zvxmg8PWoKHv7E3z8FCS2zGBiBurrkouCxpsg01moqHlWhbmvqfEwdtjYrjzIs9Gg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE2qHA+50ob/Qlay8riqYf+I76i14UmnnKkub7L2TBG/2gcQIOo
	1TJk8meakQ9fbzSgUZsZH8uDg6xt+AjSWwbALECrkEzbQRwtkchTHvKgLK89VtixmbkGtKkWye5
	bzpq1ZTx27ETWaRQXb/nE/kZ5i2f4tHo=
X-Gm-Gg: AZFdTZdcKilkSZ6jeTT8dBt4mMO+oPB0quOK/vrR9VaWX1REQZ/urv4QebceCs+6egh
	TDtfEqT4C+oyUYsWJMXGykpJl18sXP6V0wDAe6UYpxKZ/JbWYPqua7D1bKFnv+y0IMVbve1+7iW
	+PZaAHehVZ2pccffiedMAyBtHy+vzWHW622ECtYivgwGJaxEcYuqYwhm5cVI4NrrZju6jG8Lww6
	U0OZWyGvEokA8yqa6MheA4zKgSVo2vz8Qkclwc1PnE6ScEHL6pXrbRSeI7nnnX843ircsTJbVy1
	ijSxSO4r03xBg59HgThpZUnanQcSX9bLUHQk1AOyxs7YRmUoaZrGLpzRXuTbEfWda0S0MRxBHSN
	NNh2Xdua3U0eir1kLH/0v8i9UHzmpj03ysm3ojcsDhbjCuI0jNr434sll
X-Received: by 2002:a05:6830:7199:b0:866:61fa:ec0e with SMTP id
 46e09a7af769-86683ee2b4amr17234015a34.2.1798475714668; Mon, 28 Dec 2026
 08:35:14 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261226014629.440806-1-leow149@lucidmail.xyz>
In-Reply-To: <20261226014629.440806-1-leow149@lucidmail.xyz>
From: Marc Taylor <marctaylor700@gmail.com>
Date: Mon, 28 Dec 2026 09:34:38 -0700
X-Gm-Features: Aa3M54rdht3U8Yg5nWGD6bNbr7rYbs_VCC-XbUn0wfRqzqoIL5NWNc1gyV2Wxv8
Message-ID: <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com>
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset
 controller can be made
To: Leonard Widler <leow149@lucidmail.xyz>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

thanks leonard, appreciate you picking this up. i've got the rg35xx
plus (h700) here and can test on the actual hardware, just say the
word. happy to add a tested-by once i've run it.


On Sat, 26 Dec 2026 02:46:29 +0100, Leonard Widler
<leow149@lucidmail.xyz> wrote:
> Since pwrseq_simple asks the reset core for a reset control when there is
> a single reset GPIO, the probe fails on boards whose GPIO controller does
> not use two-cell specifiers: the reset-gpio helper only handles
> two-cell GPIO specifiers and returns -ENOENT for anything else. All
> Allwinner pin controllers use three cells, and arm64 defconfig has
> CONFIG_RESET_GPIO=m, so an mmc-pwrseq-simple with one reset GPIO, the
> usual SDIO Wi-Fi setup, no longer probes on them.
>
> Treat -ENOENT as "no reset controller" and drive the GPIO directly, as the
> driver does without CONFIG_RESET_GPIO. With a single reset GPIO and
> CONFIG_RESET_GPIO enabled, -ENOENT only comes from
> __reset_add_reset_gpio_device() refusing a specifier that is not two
> cells; a missing property or CONFIG_RESET_GPIO=n already give NULL.
>
> The same failure was reported on the Anbernic RG35XX Plus (H700) [1], in a
> thread about teaching the reset core three-cell specifiers. That is the
> larger change; this one restores the previous behaviour and is small enough
> for the stable kernels.
>
> [1] https://lore.kernel.org/r/CAKNLDZPXzah6h_rj3YmZtf+WvAbFRNVxr2XGnRnuUpfMH-PB0A@mail.gmail.com
>
> The code and this description were written with Claude Opus 5.5, an AI
> coding assistant.
>
> Fixes: 73bf4b7381f7 ("mmc: pwrseq_simple: add support for one reset control")
> Cc: stable@vger.kernel.org
> Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
> ---
>  drivers/mmc/core/pwrseq_simple.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/core/pwrseq_simple.c b/drivers/mmc/core/pwrseq_simple.c
> index c95cf1662..acc49906c 100644
> --- a/drivers/mmc/core/pwrseq_simple.c
> +++ b/drivers/mmc/core/pwrseq_simple.c
> @@ -137,7 +137,13 @@ static int mmc_pwrseq_simple_probe(struct platform_device *pdev)
>       ngpio = of_count_phandle_with_args(dev->of_node, "reset-gpios", "#gpio-cells");
>       if (ngpio == 1) {
>               pwrseq->reset_ctrl = devm_reset_control_get_optional_shared(dev, NULL);
> -             if (IS_ERR(pwrseq->reset_ctrl))
> +             /*
> +              * -ENOENT: the GPIO cannot be wrapped as a reset controller
> +              * (e.g. #gpio-cells = <3>), drive it directly below.
> +              */
> +             if (PTR_ERR(pwrseq->reset_ctrl) == -ENOENT)
> +                     pwrseq->reset_ctrl = NULL;
> +             else if (IS_ERR(pwrseq->reset_ctrl))
>                       return dev_err_probe(dev, PTR_ERR(pwrseq->reset_ctrl),
>                                            "reset control not ready\n");
>       }
>
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> --
> 2.98.0
>
