Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432096;
	b=I4paakOYR0Qg9IimhIR6KbImbzW9kbTU/+avOSoIBJUF2sGOJ6rLC6qTQBdzbvYFiOxA
	 eQvcPyi9OECI/WCBArtcAkdUNgykg+FdDQR08Lo1Y1qUSKbjmx2LHN9dvOcQfQIMjn5Th
	 n9Zr8HBg+rqDiMrwxg0uWU8ZGuEx8i/WxrnSM80l/CzHZSMCDlJxbJEE54NWSa5Bgxr6j
	 zWljtyp14rR7JJj2nabC4SE2LCSDf2vf6GrFu1hxPKRgnV4KiR8S6raQBpcm81Kg3AcTh
	 NOHUVXBNat3/gwmPF94i88Pxn+2JbVzhwJToi/BQay4qelgAWdQT6mVku05WX3TmIsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432096;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=888WaJ19ZAjBxEOlrmv68HAxWlyMBfetx9+MCQ0yFgs=;
	b=1HYeVpwsIDR/qysi6CjQp0q481Fsbktu2B4p03B7dONMEYNaOJ8mEYQTEMZ/6WJy1BeM
	 JwlsHQO+/+km+NXd6Hx81tgzUQtGAz4ip/nZRToOgT/zLnZ014hv6fgVoAK9TlCTtNXym
	 sjE9aZ3FCRLfOaZcHDxReRnfOuJAvwuowcx/jxLgtcTOeBI2X8h3oHZEiSfrEinOkI4ay
	 uh1a9PzeRdf0xM4n2Vxq3Y/c17iN5IMpGkP+Qe0czPA4VXo0oeLxF690jr5X2ulJzx6iL
	 /czsUlRHxH+QUKK0aIHv4Zr2cOYtlsLN01iPw+9IEWNBrHRPULQvGjLSGhzPX9kfuqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QBHdIugW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WyIOoMq6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B60606A31D
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 14:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B60606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QBHdIugW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WyIOoMq6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb30i3380468
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 14:41:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=888WaJ19ZAjBxEOlrmv68HAx
	WlyMBfetx9+MCQ0yFgs=; b=QBHdIugW1DOa6sduhuZlxUT2EEeDjyGYlFBKsTQr
	eSuJPT2gra9hlaLWxWg4SjvLNtWo3t8l4M2mGHpFdsfQP4m49f/lgde0wOHrKKuK
	T8yzbrDD/KZ9R6fUBFNXZ02w31D5NGwxHcm7G9YidO6T9SYLBIwaNDp+Oeoq+m5n
	cZETpA3FhZUQVn3ntsOzJ3dRoyV2nugBlzBXT5iaVoUnf2Y/YlSAak7+2kiux9yY
	Q4L79PlEO4k1oUlV/ixFBTrqJXEm4zm64De9ZHN0fcNt7QFY0NTCKrODABJm/dKM
	9qsp7GtCulytSC9/uGiaQ8ohxRddEhFA4dwqEzFVBLNing==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9jvm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 14:41:34 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e6eed6e76so48871111cf.1
        for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 06:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797432094; x=1798036894; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=888WaJ19ZAjBxEOlrmv68HAxWlyMBfetx9+MCQ0yFgs=;
        b=WyIOoMq60T8kGxNimgtjuzRBr5WuwHUthIofFAMqSCzjv83ZoNiTc3zv8GzJ+D1bDt
         fd6I+3pfunJna6TPyqCmrSqX6bqhzP6M6QaOt99ul/wPs/DW9mbruO36biiSC949DMIF
         VFRGRVz07ogkX9pzwR1cdgTtHrem2BwV812RkOcIVDi/dUHaclgxbRg88c9zWmwUKaRl
         VHeKCMep8VItwYVsHarvae72L4QJlHnvLuPTbL4YR3FTvv7k1NPp6MYerETChb0NrZf7
         ZPUQt5eFKC5i1FEykaW1jhVsRefFF5hUOzNezmFuMTsPSKWtBVB97NXBA/f4b/B+vBL+
         QnBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432094; x=1798036894;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=888WaJ19ZAjBxEOlrmv68HAxWlyMBfetx9+MCQ0yFgs=;
        b=T9IfA6SYUY+21w4r+OWPdOvmzZYQWTR2kjG0WnZhqjvsqdde3f7XRwfrhzeiAHTD7w
         Rj5DhnCJacZ3+04JOD5a7mtaRFgQaQNnvLZUQfsYU2ibpOFds1kmPiKKn858SY/JFwQM
         BSplWDSPKknSePFvLqz8yrOuTvIB59GlyG0V2w16nHo1g8z+lFUc10RRqE/+lA+ikuX3
         DHR1KbP8F9bnD/d+vob04gUgu+2S4vAmk3uq/sov73t+ATojXn7h3dCDOFRHO75Sqldi
         ck+xjUXEVgN+11R/tdC7PvrZoQAwDC6NX/gWvmKS1deqOhUmctMnO3MlKgJz4QK58XBt
         Nkwg==
X-Forwarded-Encrypted: i=1; AL+hErFqdWu32bbgfHUPiYgoU2K+ECDFQEcwGgjms3x+bmquszxETlhURWtMiHG0/NtNhdS6rpxoS/d+M7U9Xg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHvFzp+dhAxUfqc1Cc7L/p2MdgFByxBsPVNkv2XjGodkAe6TQ/d
	23WkOmb/MVOjebIlfHm5hfrlE5cR3cowLR986V2mH+x2MqoUJC9jP9JU7nkUdpC3hrWq5fUiDGA
	/HgoG3ZQj+DLh0DPtwNhbk2fCvOWgzO+YrzVVF+iDKNY1LGgE+PPEiq83GexCudlQ3w==
X-Gm-Gg: AZFdTZfZOEmVSSiORtjttbBCZwRhE5vOpjIm8rMcgr2NnMsaXCWPS7EGBSY6LnZ3a61
	BC7XPbc25kFZe8ucuRD/ThovybwZfP57B0qj69rhE+N8Vz79gE4WpjJ2mZr0EBchTVd6rwnBiAO
	f+4OMWd0+dXp0194G/f1iMh25q6K6tJfFadK8JmKssTWc42MDHhS0ykxLKGUwKDBR/dPaVQWpmY
	qW3YNE+e026bvAajW/L3kFNFrRtCsdaXDVxYTWV7zmDKpHF+Mc4ZI8LW/DsAdS41G4jB3Cj7bar
	jn5Po+dqkQ5KUO2D+Cy0FE29QpO6l3Gs6atcBLw+1Pb7YtIoizctbidlFKFBQFfr65K45yGDSQm
	NFIgFotYKYDu9YcJukuThzOn20QBX6G6WOUGHNdQFhM5c+EGSi0ilzGjB5S9u/bZsOXEKVJBE/o
	XikmoSSqRlPPMoK06BwOmmD/a1ws68szRGx8yFqdf1DgFa2zu2077vxyWo6AuNV1KBZVBgNKvm
X-Received: by 2002:ac8:5987:0:b0:539:c527:259 with SMTP id d75a77b69052e-5603de35e95mr52753791cf.76.1797432093891;
        Wed, 16 Dec 2026 06:41:33 -0800 (PST)
X-Received: by 2002:ac8:5987:0:b0:539:c527:259 with SMTP id d75a77b69052e-5603de35e95mr52753101cf.76.1797432093244;
        Wed, 16 Dec 2026 06:41:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dee80fc3sm6957411fa.30.2026.12.16.06.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:41:32 -0800 (PST)
Date: Wed, 16 Dec 2026 16:41:29 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>, dri-devel@lists.freedesktop.org,
        linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 22/35] drm/panel: drop the orientation workaround from
 get_modes()
Message-ID: <tbwxhsbjhnikchpfryojcjllcgfn5tgacrgh2l4jeqoph3c5wf@j2lmmz4g6jwt>
References: <20261026-drm-panel-funcs-v1-22-5e3070a3478f@oss.qualcomm.com>
 <20261112143330.2576419-1-romain.tisserand@gmail.com>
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
In-Reply-To: <20261112143330.2576419-1-romain.tisserand@gmail.com>
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22a31e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=3cdMHPLEaSdhk_cltxsA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: uKz38xkP6l4UoohCM8Hic1xUOqhH-AYQ
X-Proofpoint-GUID: uKz38xkP6l4UoohCM8Hic1xUOqhH-AYQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfXx3GsSlvrLTFF
 cqmji7YgfZO4hr845YmmsW4IwVuOywxhSq4R726zDIXBC0lqDlYMhviU7zFGgoS+yiue4TX4rH3
 dLxfXJNz4V+62zJT+xM3toZqoH18M/w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX2aOtK/kETFmT
 XVYK13Zl+2dH9jKl7+SmGJyzPJ/4JnruXTO5wRtEkA1BIuRV5KYbFWZLkTmWaGdVVVgzLOR63iu
 SjamuDFwuvm9aFzlmlWMqYsBCUaCw5RHKOlqjvr1VUz2R44pbhPpr6IIXDPyvAi7zRBrscZeJA/
 B35tLde93vB/4e6JsxPkFgZUwc9O5DTQogsPpqvmixIge7YgPjDhpCsVGUS2h7LkeaTbDzoGXSB
 M4JOWFMuQEqOLpnZDTKT1WWJkHS6uaR23o0beY7hOE2VPQ0whxO55/5HfAztACXJpXccqI8j6rK
 jiKDJQLYyxUb9VPPaE2EfYQSL8cnaiGV5DLVpb8310ZeMpUdGGT//gSDcsiaUHRJ8jhQokaDxvy
 Uo2fXLuMX2eCgnLfUckWTEYwrMgruqGUMbSbPnJBjbtis+DFT7URzAHaoVa7zCmquwstXzi5bXL
 TOFWBkjzqulhEILi6MQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160058

On Thu, Nov 12, 2026 at 03:33:30PM +0100, Romain TISSERAND wrote:
> On Mon, Oct 26, 2026, Dmitry Baryshkov wrote:
> > The exceptions are sun6i_mipi_dsi, sti_dvo and the Tegra DSI, which get
> > the panel only after the DRM device has been registered.
> > None of the in-tree boards using them has a rotated panel.
> 
> Two are on their way for sun6i_mipi_dsi, both A33 handhelds with the
> panel mounted for landscape use, rotation = <270>: the Miyoo PocketGo S30
> (ILI9488, panel series at [1]) and the Miyoo A30 (ST7701, not posted yet).
> 
> I sent a fix for this gap on 1 November [2]: sun6i_dsi_bind() reads the
> rotation from the panel node, a child of the DSI node, and sets the
> orientation on the connector before the DRM device is registered. It
> does not rely on the panel driver, so it keeps working once the
> get_modes() workaround is gone, and it skips port/ports nodes, so it
> does not mind whether the board also links the panel through the graph.
> Tested on the S30; it still applies to drm-misc-next as of 12 November.
> 
> Could your repost of 15+ take it, or point at it for sun6i_mipi_dsi? It
> reads the DT itself rather than panel->orientation from your 23/35,
> because the panel is not there yet at bind time. I am happy to rebase it
> on top of your series if you prefer.
> 
> [1] https://lore.kernel.org/all/20261109160706.2272332-1-romain.tisserand@gmail.com/
> [2] https://lore.kernel.org/all/20261101203406.1360656-1-romain.tisserand@gmail.com/

I will point out [2] in the cover letter. Thanks for the pointer (also I
commented on your patch).

> 
> Romain

-- 
With best wishes
Dmitry
