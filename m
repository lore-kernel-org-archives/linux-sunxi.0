Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496744;
	b=mZQSxUMnINQykfi8Q2VV9acDfByYK3VlwJfC+bVQ70PuLxntKzfs2i3zZ0XYJnNCzoSD
	 EgPS/q/0lZI/DNYuMd3dpQNj604/vzOKiGxlVyCxI9wDEt5SMh+r2ycX96J5mwhwyReo2
	 mi1Smb/zbYpqG7MA0lXdJv3j+aUdcCojONg36tkygvkONbBjsTifVnOOlDtqagJWq8iTh
	 Sa5G9UApzDd4343vV96E9mLgqXA6Ow7neZj/DG5xfQQsGqaXqB5sEmdUVKVQf2MnBuFqm
	 n1Kc0Xc/K4nkhko0ZEEl304GLpn51YcE574v75pdjbMwZdM1SVD+kcqQuV/qx32CMwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=q/SeuF6/kNaTHqR0ZjJ5Ad5yG4zLVcnrplaSgkMMPGQ=;
	b=Sn3dIlOPbdFkIgBsiV/oIJ09I4duogXyQyGQnefJWA3biXKTDxT4x9YR+M1TDdN5NEW1
	 WmEbkeK318OezU+uBLLoApHixNaye4/ttC0ciO3iSQ04H532Tp8SYPGakelJCHfJht7dw
	 pDElBSe7qSBs7qP+siUWlPMmfAEzn4NRyqDD60/of5Cd6D3eJz92vnjYoLPHl4wdaUTU3
	 INszSUhN7ZRr0mLBllDXxmTWn/jOB9jibK8cFnivl2MJTiX67nONJ4pS2nHNHRGAVYq5O
	 7IJfh52xCIjdvDLPjoq04ZlfSCZGkIeXvdgOmvT0sr/eygrds3awR/+YQuPA9wWRcig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ruVQ9LRr;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4C1606A6AC
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 08:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F4C1606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ruVQ9LRr
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso4186455e9.0
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 00:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797496738; x=1798101538; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/SeuF6/kNaTHqR0ZjJ5Ad5yG4zLVcnrplaSgkMMPGQ=;
        b=ruVQ9LRr01usNeGowz1cElJmxUGiwuPYp9GchNwidL/VpXx47eUaGW0YCEiG8LUpQz
         lE1k/UoJH2ov9FTICfIgw3yGDAquFtWJJ1QE1hPPMC/V4EOOlwXrEiZVgzPa8jJwRpOU
         8xKf8kd0ZSxEs3BcYZKLCO4xnDGZQdwa1PcFp09HNIuuEwx0cP/T2rAUyMAvP5MTyvip
         yL6uKn8VjHntyuq3nZBG33cCmM9xEwhZR9JnVFAa3Yp3LuK+dVJ646j+i7X8/N+KgORu
         nBanLBZOaXcY1ryiCTSbGH3TEXu7uplOWD5FrGakiGx/9W42Ul483uDQSxxF38m9HNWB
         aaaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496738; x=1798101538;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/SeuF6/kNaTHqR0ZjJ5Ad5yG4zLVcnrplaSgkMMPGQ=;
        b=TvFOHNPV60UAtkCSbdsNjmnN+F7uFltw1My15Sl+lqajJCunLj9+lyWjKxSxg7PNBX
         nVvok3Clb7JgQlMDPPzxpm9AkCjyahyV3xL2b6A68xb78dFPyh1OB4Nt7NIl97rSaqX0
         y19PObuZSRFTFetdB92tV7I28+DNaoTkOcaqnI51XAJgvBpmM5Lgm130iGg6BWCVuxgy
         zZG37Ag/hho9zaexRRZRVduzZPsLRiPJSwS7rmH9TUHbI7BbQUjTNFxUIJNqo5f4lI07
         kIkJvQsIt0NMQvkgV27v0gzyvm2SDE0rrAa1ewl6KcniLKUFy/LQZ29XyfNbKPnN12rO
         Mvhg==
X-Forwarded-Encrypted: i=1; AL+hErGlz5mnc3ubFz4VKuL0BHZtSbT1PiedR0pg00dT0Ex825Ei+dgvTJJYXPlYYNdpICf8nbDpF9cXqXgg4w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHdXetnRMzYjhmZ6ss7rrGJznJZ7itaXfv3UGcZipy1+lgqyn6N
	r46/oIFUDJDHKLmtsDuw5RWYoI6wF7LF7ajkiYuaUMY+z3fwTUR6AeXNLngrpBsn+pU=
X-Gm-Gg: AZFdTZeKnYr6XdcZbPgpaj0uRDGulgVVfUADGvXoP/OhbOY7yTC/vQsWE49dOZGJYB4
	OX8DnzrtALbVChsJKqdRAwQhFLIdqsII9035NhE2pFaTW5T4Cj21KkqCdlAZrYzC8jmk4g9uaHh
	cV8/2slKNvgQg4sfz65trdL7OmlWGKCj2yhAwiR9Ca2w49qk+PnaBTaSwJY7I4TrRt059Ac5JtJ
	2/vI99Cqe08Ydm826896ByFiEBC/t5Ugcgd5KaBhr7ql2G2jUUrfuj2LfSzzoYh3d5f8Jbg9VgP
	e682bBhaC6NVOLMe7ty0JlAGVKXDx5xYJ3dyjI81Xxq4FszIRCxZZA9+ickgq1qGa7eRRKdTFt3
	CbV91RVJvW276CJPqNvLNqoeW+q1OnieML1SdHZPgJ/Luoj7p1CA90WlR/yqTibRU8vUh2+4J32
	avsnsDId0+rMPgWskjG/hAP99jAQJB6sXcravoeH0yqksdNTJBqaEm1nw9cWjRbynTEK9PgSVAs
	SZjgXd5BVtAqVnoI0MFdpzW3lAUenhnfiChUQo/7djXummDh8jOlLWnCHyAcmH3WyYkt98ymKKb
	PqZVh7Tjkcm+hHmMawE7+Ia4Sbv/34BD0PYdVL8YClo9niioI/Vi2i8gusRqBj+MWUWimI3wDF3
	aIvBa24eE8H4phqT1JGuldEqZGdS5qQ==
X-Received: by 2002:a05:600c:4283:b0:4bd:8206:e828 with SMTP id 5b1f17b1804b1-4bd9900e4d2mr37124915e9.12.1797496737499;
        Thu, 17 Dec 2026 00:38:57 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm239253f8f.6.2026.12.17.00.38.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:38:57 -0800 (PST)
Message-ID: <a7540851-bff2-4982-bf7b-203585d65711@linaro.org>
Date: Thu, 17 Dec 2026 09:38:55 +0100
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
Subject: Re: [PATCH v2 09/11] drm/panel: read the panel orientation in the
 core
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
 <20261216-drm-panel-orientation-v2-9-10f900a0d5c8@oss.qualcomm.com>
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
In-Reply-To: <20261216-drm-panel-orientation-v2-9-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 15:47, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Panel orientation describes how the panel is mounted and comes from the
> common "rotation" DT property, yet each driver has to parse it and hand
> it back through get_orientation(). 24 drivers carry an identical copy of
> that code and the rest silently ignore the property.
> 
> Parse it once in devm_drm_panel_alloc(). The callback still takes
> precedence until the drivers are converted. An invalid value fails the
> allocation, just as it fails probe in those drivers today.
> 
> As a side effect all panels honour "rotation" now. Among the in-tree DTs
> this only changes the Motorola Mapphone panel (panel-dsi-cm,
> rotation = <90>).
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/drm_connector.c |  5 ++++-
>   drivers/gpu/drm/drm_panel.c     |  9 +++++++++
>   include/drm/drm_panel.h         | 10 ++++++++++
>   3 files changed, 23 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
> index da0b16f25ac4..91a0d4ad409f 100644
> --- a/drivers/gpu/drm/drm_connector.c
> +++ b/drivers/gpu/drm/drm_connector.c
> @@ -3392,7 +3392,8 @@ EXPORT_SYMBOL(drm_connector_set_panel_orientation_with_quirk);
>    * @panel: panel that can provide orientation information.
>    *
>    * Drm drivers should call this function before drm_dev_register().
> - * Orientation is obtained from panel's .get_orientation() callback.
> + * Orientation is obtained from panel's .get_orientation() callback, falling
> + * back to &drm_panel.orientation if the panel doesn't implement it.
>    *
>    * Returns:
>    * Zero on success, negative errno on failure.
> @@ -3405,6 +3406,8 @@ int drm_connector_set_orientation_from_panel(
>   
>   	if (panel && panel->funcs && panel->funcs->get_orientation)
>   		orientation = panel->funcs->get_orientation(panel);
> +	else if (panel)
> +		orientation = panel->orientation;
>   	else
>   		orientation = DRM_MODE_PANEL_ORIENTATION_UNKNOWN;
>   
> diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
> index 26d9378563f5..a858c77ab03d 100644
> --- a/drivers/gpu/drm/drm_panel.c
> +++ b/drivers/gpu/drm/drm_panel.c
> @@ -895,6 +895,15 @@ void *__devm_drm_panel_alloc(struct device *dev, size_t size, size_t offset,
>   
>   	drm_panel_init(panel, dev, funcs, connector_type);
>   
> +	panel->orientation = DRM_MODE_PANEL_ORIENTATION_UNKNOWN;
> +	if (dev->of_node) {
> +		err = drm_of_get_panel_orientation(dev->of_node,
> +						   &panel->orientation);
> +		if (err)
> +			return ERR_PTR(dev_err_probe(dev, err,
> +						     "failed to get orientation\n"));
> +	}
> +
>   	return container;
>   }
>   EXPORT_SYMBOL(__devm_drm_panel_alloc);
> diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
> index d9059a9606fc..23170f806ded 100644
> --- a/include/drm/drm_panel.h
> +++ b/include/drm/drm_panel.h
> @@ -236,6 +236,16 @@ struct drm_panel {
>   	 */
>   	struct drm_connector connector;
>   
> +	/**
> +	 * @orientation:
> +	 *
> +	 * Orientation of the panel, used to set the panel orientation property
> +	 * of the connector. It is read from the "rotation" property of the
> +	 * panel's device tree node by devm_drm_panel_alloc(). Drivers can
> +	 * override it before calling drm_panel_add().
> +	 */
> +	enum drm_panel_orientation orientation;
> +
>   	/**
>   	 * @list:
>   	 *
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
