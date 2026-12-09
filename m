Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831290;
	b=fUADGa/BC2touYIL/EgB+moW94RpOl4VRNuwJ6QV9clMEPqGGAJU5ub/L707eGa+6U2x
	 sgzz6MREgDAprZ/gFQAVW4NEf96czOJgaBGwxcuAtVJNIYthJvduHLnv8UGfMXXD/pXAU
	 Mu6oZ8dlbPyL8oWFwtUfh4GPZTM+vDdsRdy3/0w8qq/G7IOID7Vb6NLQ+/Xbzci6vimzm
	 XhxzzEytxWiOSURxgJvvHGwd26o4JVnsHCfi0X6dpfI0Ie2UojS/OmMab3j9cK28HCwIY
	 7atRllujxVZGKWBDgVG48O+Ph2DmLb1QEioJVuKz0cQAwqfmycDDoe7Bo+JIvVJ24lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8/EJgOQN4r8lWtq37gIiKfE3opBMO7JhjVVICpgb5BM=;
	b=m4G6gHzVbPamShNTokN5gWZ/HYw2CTXn03jtN8FVjwj+DfeinZDkHU4LosC2j98CDtkm
	 ncpZITvQQ77fAMEJsnXCk/UBDyzj7hh1aAwmquMvKBR+aJrCV2Cv2gqXT24Z8nAwAV1Es
	 cp8p68zXFiWrCQFjclJjs7EHtPDKsLdNICmV5YxPUPN76wFrhqrBpeLPtfEd/mfJFasfS
	 YJl8YZBRatlJ9YO724dnf8LB72nDKUxJyANKs6A9eL4wo5f4M/gtvJ+SWtplY5rP+L8LU
	 Q1SqB23EovbM5IKKzcv2ExmQk71yfQfUpcgYZHTMl+GbM0Aq5Wx6YCspEx0J2ndMcHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TtOZvKos;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VM6pJS9/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5BE606A338
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 15:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF5BE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TtOZvKos;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VM6pJS9/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkXk2234372
	for <linux-sunxi@lists.linux.dev>; Wed, 9 Dec 2026 15:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8/EJgOQN4r8lWtq37gIiKfE3
	opBMO7JhjVVICpgb5BM=; b=TtOZvKosYxjNlHHf0594Jk1QeCu4TdGFOXuW3jld
	IqkBK1D/JEIlHABtazp5F+r2Vm/3v1I5oCemcFAULPr3mat1A0SvM3jYHKTo7Hej
	vo7uJPiY/vOzogmx8jVqG2ms86YTpbzWmbM4DT2hQ/I2stylYKpt6xWcpOsMvqmh
	8sGJmBqGpVfHIvoqLixDVtQz/AaYrsg0kwHSJkg6DWPCWlDW8TRqvTOY6JteISZw
	ImXIFEKq0wB/KnrYyvyYZBpaZz0ex/mjj0MZvPgcB8RV0TgETT3UzSev30QP9ZND
	qoQsXI9dwaIvWljrjmBzOhz1DU4nmhRmUmqFEltBxOyhYg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtck6xq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Wed, 09 Dec 2026 15:48:08 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e13604fb3so694127241.1
        for <linux-sunxi@lists.linux.dev>; Wed, 09 Dec 2026 07:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831288; x=1797436088; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8/EJgOQN4r8lWtq37gIiKfE3opBMO7JhjVVICpgb5BM=;
        b=VM6pJS9/LDEJ3HT4vmXQWyHPtonlGTZ2inMSrUAj1boAYd5pVRiL0RY246f1LZ9YTI
         9DeKNq61zi+/mB3CMFz7sT5N4N6QJ0qAFN0S6S6k8hkG47tsWmg56CcHwlXSsBijJ/W3
         5CoMqa1aK6ghuZfEH3Yw5Zbd1IpXC3Cp3qOqw4itFnkDJfOQVmy27B/thOOOM+D1wXdj
         OupcG3VGyEIlN6qCdXJL36+khPyhDYSNPaNu2p8Dlr/gRwg0u1oqQSk7nPhr8UhdoKWc
         jyVFwUddp/ysPABsIWp9yWrKVjMCcHV7rehxf0c2Lc9RvtetnahMJkb66wjcNJSk1hgm
         iBXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831288; x=1797436088;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8/EJgOQN4r8lWtq37gIiKfE3opBMO7JhjVVICpgb5BM=;
        b=R0RkvY99+h4k8QLcv38UvFnYtGTGIqgVpiMUvcEykQLRwjxNxiOTJ4xCcJIR0ICqb6
         sLdO83PJV2y6x/c59WGLLQF1RvCzvPbfI64sW8EERWEla0kcDw1Qa8A+AwFQqIjRCrr6
         m97Nf+IsXBgZn83t/LIdvXMGk8IItn3+16oUAV9SyMNcxIsol9UE0TtjDTu5artK+Jou
         SLfF2Ee72iXia4qw3k94uvicu8aIP5KuwAKRjhZd59OoKlf67cfxza0j+ZtnIUwXGTw/
         GftDTzv13WNmKms7/xAbXkQK8/HU63T6RcMtLQsfwONkSz/XI6P9TwI7/YgKK2kDTC/G
         SXtQ==
X-Forwarded-Encrypted: i=1; AL+hErFTjBmsoYCw2f1Kohil0G3K8msbI9DcMKE38mNuZ13H7jSeepaU9p3/mae3WV3XqsmPA2V00YMtpRPDEw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFQA23DiB8Ne5RYkoPEwwrWfQeMopfdH6L/ErbmIR5Gxn64OkKu
	htawVGj0Hj/Pg9cj8UQyZXM0gywD3OntvbIGynNX9gL2cmOXGthWp9jT3PTwUwTbQjE4NJVAOX5
	AXJ/Mc4ZtkHHB0Bndb0IPMuGWF+y6UCz5P7nDTHEJQJa2mybJahvPs4EHWzAO7r9VyA==
X-Gm-Gg: AZFdTZcW0L1FUXeRx7DTyIFvSD9NoPrPwsphX/ajtOqVyErlXY4Au9SH527GU8oot/+
	t9OLr8TFSmWtU4SfbIWm4fSsvZSD6ScAFQZ9yn0rh3ZqwnXm6ZSoDBdQv81QXg+JGY1yRIaqetB
	CRW77QNPtrbvWNeRlUHzM5QYngOxyxBAhNYv066FGJLUduu9uWczwwFmOfIqP7wZWopsgLjYxqi
	07QJ7+CM0boYLA9sskGFOiEA4Q+IrDjletIdxp0mCrurXqMJ9waefeTb4+UZJxzSSScr6VQaT5m
	oAfsBRHg8Lvf2Qx7i25cVUbbydf1rzga3g0hMtR++FQCVBKqlca28W7oq5hfHUiQsYOadeEUnZz
	ZUkSud+qzi+foZL5yOXvm7bX28pRrrubte7COvA8eJ/Bf1FuUyGUTRLyd7Mw8FtGJz1qa
X-Received: by 2002:a05:6102:6cf:b0:7cc:2946:7f80 with SMTP id ada2fe7eead31-7db490b04cbmr1399436137.35.1796831288081;
        Wed, 09 Dec 2026 07:48:08 -0800 (PST)
X-Received: by 2002:a05:6102:6cf:b0:7cc:2946:7f80 with SMTP id ada2fe7eead31-7db490b04cbmr1399417137.35.1796831287616;
        Wed, 09 Dec 2026 07:48:07 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm7561573f8f.54.2026.12.09.07.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:48:06 -0800 (PST)
Date: Wed, 9 Dec 2026 16:48:04 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, rui.zhang@intel.com,
        lukasz.luba@arm.com, anarsoul@gmail.com, tiny.windzz@gmail.com,
        wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] thermal: sun8i: select REGMAP_MMIO
Message-ID: <axl4NH-M_n61ORYm@mai.linaro.org>
References: <20261130132741.84221-1-hppiscas@163.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130132741.84221-1-hppiscas@163.com>
X-Proofpoint-ORIG-GUID: dKgvKTI9_bljF4Y2ldyE_yHP7Lg_2ZYz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX40reyCx+fLEi
 aoj7TDRnLI7EJ363ZpviaZvyG4pVvp63k449btcaqczdh/usEd00uAc8xx1ctfLPG04DyJbIi07
 aoHxkWf2dIbm7Cdo8SMbGH7LNSS4Eas=
X-Proofpoint-GUID: dKgvKTI9_bljF4Y2ldyE_yHP7Lg_2ZYz
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b197838 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=Byx-y9mGAAAA:8
 a=Yhi1oHZ5zbdxLsb3pL0A:9 a=CjuIK1q_8ugA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX3IO5FAW8fDd7
 5/7L+OOOTBr/cYurZh1/IY5Tbh6W7AEXlYkstxtYbd+/hkBC61nqtKi7b8wl+EkVSIzGCRe/yiU
 DMX5TyPE4jp/QnVgKtb/1isIuFIz5mSEk4XE7QJ9KLlSE8B3QPgPxCFn+TA3iQDD8HRl4OyPpY5
 CqT26Lk8y5NvV7q+vW6bJJYb6eNMqHfBU0UmHJIMABqowl9QinTVZnje2nv3QYQTrSJc7bb+7/T
 UaNBVMXaQ3+Gk8PPotfE3xqTDk21Shpnmo45VnV2s5yUuHa0hO/Ys3jknzfKp80k3mWLWHAdUHL
 xuuURCC6fVRmKo9QFv7pE6wptHXCkmq60dDw+5mAb6hzTiFhtRjU/lOJpjLgCUloY/8JecmEu5f
 dzUah5z+XPaYmWQTvve6MDk3MDqDrZos4xyOPXGGgvOpiq1sjOcT6JieEZJnv+yB+yDchmGukUt
 JILSxl/lmHRY074xFPw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1011 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090058

On Mon, Nov 30, 2026 at 09:27:41PM +0800, Pengpeng Hou wrote:
> sun8i_thermal.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but SUN8I_THERMAL does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: dccc5c3b6f30 ("thermal/drivers/sun8i: Add thermal driver for H6/H5/H3/A64/A83T/R40")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Applied, thanks
