Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496774;
	b=2+t7VemU3zKLmBkbeMXkNvdPx5OZz7hBGDpGaxqdS1mhMJZaZppUTvoJ4msLWPV7c8s4
	 ZRWLUifLiVM9ZQg9mascnI98iP2I6uUrxWeGVFOMKtAhMqzhckWz7ylXXRRW58TssGMxQ
	 LGFaUkN+uM9ng8DR7IlYR9vqMXgtaJ9x6E7FgWI1AG9MLPEG+MOtUzoiopaoeZrQU2KZ8
	 8fz4ZZXQoMexM3FIOLCVBOWH9DZZfGPrt2aYm6S7G5yzkbfqBHejhrrh9OaQvJV7PBb2z
	 Gc4imwYcPqyZA0s/KMqLUDAeL4k59y9Cv+NoURCOBnIcPPLCX3XHF3O12XBvHqVk5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=H/R0vr4z5Xjw71ixMuj33kBb06XNKkq4o1fXVQSx9Cw=;
	b=amH1cBDT0NcHAoalZIyHgpogHifvuQrrk1lwyD5DayNMJn77omnMBGCkCudQSPfPCh8Y
	 S1urtShSTmkZPUFSZju+dVhuLH4vKyJmLgpntwyBBk6lfj8ngPMGfMUr0JM4yqmgnBtBg
	 KxWT0Ue71Ki0dS6nbiJhu6ObHAUE3X/5aKfNb0fZYEXxHEpHL4XROXD7Tb6w1qNGkGY7g
	 GLAozeGbWVUk1UO1uwhCjHWvXVOjoC1YnAqsY0jkbGAahGDqmpxKu5ONecEd7OgqbeGIc
	 I2hRB8UpIvbPkQNXo836qXcWmUqqVujSVB8KQK2TxseLu8fig/unZrPwQ5UnPunn4gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WKn7SS73;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BA5606A6AB
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 08:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55BA5606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WKn7SS73
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so4538475e9.2
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 00:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797496772; x=1798101572; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H/R0vr4z5Xjw71ixMuj33kBb06XNKkq4o1fXVQSx9Cw=;
        b=WKn7SS73dkNk/cdUXmswbXPW0hp9ZMecN1AtJBQwpZ6CWOktpwrHeiJY35OVtcPI8V
         ldMW7Vbe1I5IhyuocGCgt4LM5x9IrSv9dKXrzYtjP+/p6Gt5hPRPvaR/afrWCKjgPZ/I
         ce4U+Wv2jNk6ldNvmnR27NWe76dfLRQNP3zlI6oaNA/WJzvu02HYTlNqkK3idpR87j/V
         FtzOdyFuEWsyk1iRhOSTEOD/eJg6BDmqwJRZLZbOP8sQHebYZjq5RbuZGJNbGffKCsRj
         kM+3XX5dO6vn20yn6LjlFi/dSiw1KjOTJvYT77A2WED6j8s0BE6JFO9y+x29BtF9RW1H
         t4Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496773; x=1798101573;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H/R0vr4z5Xjw71ixMuj33kBb06XNKkq4o1fXVQSx9Cw=;
        b=A40KzBei/f2PRHW4HTH6OlcbdcuSDXdiehVEUJSV5wvvfyS1JhQhzw2j8hUdiU+tKK
         B6dKlvpGv5qYczHqoWGvXM5Z7kJ8CW/C9GROoJUUXTjkkSuUqriuwEE+86Lgj3iGTVMZ
         dhMrcv9LuT64a2Ex4TM93tI3puI9k3x4hmmdfCaSvg/uv2wHNZ8QshKudNmkuNwgv+S+
         n046vUuM+vtQYSGyipfkTJ7xK8SOMEhzHHMWtITh3cbMDeyvx6BAJC4gzEwDn2TRq//m
         FE3Fuwfbn0dD9E8iCF8xq9are3FbSF03lSR8zXiBLsc/vpAx0MKRAm4JPqUxxt1gxgyH
         YH7w==
X-Forwarded-Encrypted: i=1; AL+hErH48E0Ue91rdRz7tnka66W0MblhBIIwwI7C871cOHS7kbfHIuJXW1lWpoFwik9eaWzBpHoKGpwNpYkgMQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFZ3T6diwdK2Bb8Hqx630pZcGXItQ/EKTv+wb9VpFDSvlo0UkoF
	FIgTuiwC7Ap0QVwwpaYliKlS4WMU5yalr0RWiQjjzV7dVQCMma9O7gPaPIFdTQ7vrLY=
X-Gm-Gg: AZFdTZfxWtdF7o8iBU9raq/9ZzW+UMDEvYHgBExn5rEIxna3zUD8uIH/HFZMuacunr7
	zyM9glZy+E8RAHTmM9lLSLUp5avznPn6ucGnMJSQIzRv3bFuCNnchZjLQYQ7S7Su2kJO/sg5xME
	a2exzrSFV9Ix1WU1VnepUC3I3HvKRsHQuYuy4Uha5N1oemctnqEKecmw4Bj75IKDxDpkKQjXMZe
	7vdI4tlPaZRPuxnorC1dicEq0i9KsMuSw04FIBURVPI2pmE3y9cpotfDqD7LL4rAXcs5GrpH4zw
	8W9+wMizdu5mlsbTNGrAqUy4Ake6H7mmKXL8HxuTa4Sr/T6yzyjEa+ciJGIhwQLsWxJdFiw0bhU
	I4s2NkwG+WQ2PcLZfHDYb2HTOm6e9tgFXWg5I/kbKHxDT66xaSXpK7nLro82gNrt9uIYHybCQRr
	pvS8Jl2Y1J2a7whdxTXTug5hu0ytthTXe7Ij6apgmcvwHyL6DOUi3jixtIB03/233rnjzikN0Bj
	XdUXZe/K82vrfmEH4DeTS2wfPdUu8zz4NZ3OREmF3u11KhjqmbFcDk8vdo4fbL9aAloGVIXEh4j
	MG/TaQ+SiV8A7yWDzLeWQuogn4NkuuqP66nQLt6vf5I17u7iXV6xfzM/EhcZN2V+qrbvlI+oq58
	PAxNjrOXEk3C3FwntQ3lkSj2TrFKoXg==
X-Received: by 2002:a05:600c:c173:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bd9e0b40c4mr16058135e9.7.1797496771905;
        Thu, 17 Dec 2026 00:39:31 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm246423715e9.2.2026.12.17.00.39.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:39:31 -0800 (PST)
Message-ID: <13530f6d-3f91-4ba5-be77-a64ac7d18957@linaro.org>
Date: Thu, 17 Dec 2026 09:39:29 +0100
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 11/11] drm/panel: remove the get_orientation() callback
To: dmitry.baryshkov@oss.qualcomm.com, Andrzej Hajda
 <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stefan Agner <stefan@agner.ch>,
 Alison Wang <alison.wang@nxp.com>, Paul Kocialkowski <paulk@sys-base.io>,
 Yannick Fertre <yannick.fertre@foss.st.com>,
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Philippe Cornu <philippe.cornu@foss.st.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Douglas Anderson <dianders@chromium.org>, Ondrej Jirman <megi@xff.cz>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Igor Reznichenko <igor@reznichenko.net>, Michael Walle <mwalle@kernel.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Jagan Teki <jagan@edgeble.ai>, Jianhua Lu <lujianhua000@gmail.com>,
 =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>,
 Purism Kernel Team <kernel@puri.sm>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev,
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-11-10f900a0d5c8@oss.qualcomm.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261216-drm-panel-orientation-v2-11-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 15:47, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> All implementations were copies of the code that lives in the panel core
> now, and none is left.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/drm_connector.c | 9 +++------
>   include/drm/drm_panel.h         | 9 ---------
>   2 files changed, 3 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
> index 91a0d4ad409f..39655dc4a4ba 100644
> --- a/drivers/gpu/drm/drm_connector.c
> +++ b/drivers/gpu/drm/drm_connector.c
> @@ -3387,13 +3387,12 @@ EXPORT_SYMBOL(drm_connector_set_panel_orientation_with_quirk);
>   
>   /**
>    * drm_connector_set_orientation_from_panel -
> - *	set the connector's panel_orientation from panel's callback.
> + *	set the connector's panel_orientation from the panel.
>    * @connector: connector for which to init the panel-orientation property.
>    * @panel: panel that can provide orientation information.
>    *
>    * Drm drivers should call this function before drm_dev_register().
> - * Orientation is obtained from panel's .get_orientation() callback, falling
> - * back to &drm_panel.orientation if the panel doesn't implement it.
> + * Orientation is obtained from &drm_panel.orientation.
>    *
>    * Returns:
>    * Zero on success, negative errno on failure.
> @@ -3404,9 +3403,7 @@ int drm_connector_set_orientation_from_panel(
>   {
>   	enum drm_panel_orientation orientation;
>   
> -	if (panel && panel->funcs && panel->funcs->get_orientation)
> -		orientation = panel->funcs->get_orientation(panel);
> -	else if (panel)
> +	if (panel)
>   		orientation = panel->orientation;
>   	else
>   		orientation = DRM_MODE_PANEL_ORIENTATION_UNKNOWN;
> diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
> index 23170f806ded..0e208a68d056 100644
> --- a/include/drm/drm_panel.h
> +++ b/include/drm/drm_panel.h
> @@ -121,15 +121,6 @@ struct drm_panel_funcs {
>   	int (*get_modes)(struct drm_panel *panel,
>   			 struct drm_connector *connector);
>   
> -	/**
> -	 * @get_orientation:
> -	 *
> -	 * Return the panel orientation set by device tree or EDID.
> -	 *
> -	 * This function is optional.
> -	 */
> -	enum drm_panel_orientation (*get_orientation)(struct drm_panel *panel);
> -
>   	/**
>   	 * @debugfs_init:
>   	 *
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
