Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430863;
	b=TDNXsQDk5167XW6ae6QB0Cn8xpmWz9pXHI+cJlz17tRJ6Q1m92ALBoUPwHco1VP91Ll/
	 4dE3kktsHR9zcRvKERJxkUk7Wiw1+Bn7wdMj3AFwU7oPHh7vk0Yei8wlcIqM+iizDRJxZ
	 uqDkM2AVg2XMoB0h0lKiJOmHxhj/4lrPwKq/x5sAA63PSFPdJUPOGGEvbMPfX7vdNRrV1
	 jhYTi18u4aeuc9hBvra01ZpEmaPrQ/Ah9YElOduYTDtJJ0M14CSx/dPQWrcrCAdrxszYs
	 vuVDDZ+UTwXTyA8SChg9N07WX+OlQud8uBvjYk1DXHpdjAD9WfKq6DIgTgXdyfJLyyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZS5yrHVEQsOqi1+x8ysWBNKZ1RTdNsWwVzQIHG0UUbM=;
	b=h79+/zz1bN7zZoZbghmCfsuUU4Rgb/Q00Z0SPPiUwmlW5P0uApWfNIWmRy2jL6eSL7KM
	 fbyeiwoWH/OIHXRTx7Tl/279fMUweS8a3DOqGG7yWSw3fhMmLjK7Qdlj/zh1wAyHkmYcf
	 BAjcRugUm5YOkIn7yhqsIUO19b/pXQ/vLFCSuPDSTe8WN+TWQHKHMQNIEOMhB8bp+qeac
	 GZUUluYLYx2TYwSdheZS9mDkcyy8avtSqpu4MZWLZgmZKvzzrNzlhVKhLhP/FptnROsFD
	 i7nrvASxAf+VXAxCWDtcJl6q8u7FNfa9ns4dJIJV7jlSAH0JP9FgCuNUXquOWirM8gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OegcquEQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4HiDFY5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2681A606A321
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 14:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2681A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OegcquEQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4HiDFY5
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbFJF3909887
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 14:21:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ZS5yrHVEQsOqi1+x8ysWBNKZ
	1RTdNsWwVzQIHG0UUbM=; b=OegcquEQaNTh4agdRt5bx7bgui8PBjUbnCQsqA1B
	2qVbZKxrjD8GJD7tfDusC5iFgKAFfBg6t1gfqU8sxo5iMyrpd1PyjzElWCYADNtb
	vvQSvStj17oIWuFK2T08d3XxCg1LNoZm8BjwW9WPRqXDkwssQRuLa2i5T1q9T5wv
	j9h4hUqrwZiG6Dv/yUpM3jyoDWsvXmBTl9PwRHBMwMu/9vM3bLtWQr2KQRxw/whE
	9fkXcmzsbhvt4Xkg5HIE4OGV8RGOzUQLb+Rx/WWAPmigCnR6kgHFcDOPEYc2eaDR
	QrL6dyruatiVQFTT3o5oGGxnSMTa+WS7TbGvK5Nbd809wQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh343b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 14:21:02 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eac9b7e31so26378751cf.3
        for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 06:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797430861; x=1798035661; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZS5yrHVEQsOqi1+x8ysWBNKZ1RTdNsWwVzQIHG0UUbM=;
        b=B4HiDFY5W43JUuD6jv8/19wJj5mHMyOwH5OJK26ILKyLQQXINN9sBKz0cR9qA2p4MR
         R1H71zR+p+OULAzeAabCpMm2f4bFDGnSklDel5WynKzNHEjZnDcLw+KeftFWuIZVaCrg
         S8EPJPe77t66VERWb/TdKbVojo26zf/hACe9BWiz4xPKNazQuX0QeHgLG+iMNLITO5ko
         5Ci7ziEpahFn316KcvVQOWPyyTCpyy51sWOP9Wo95HnCCMUhv0uOdIkcNdfXBOznRmCv
         LnvgWSfme5nVysVUct5a8f9WX17wpXpd/uX8yzpadQT07+6JWFHGJtjm+c86iDyLru8h
         hghQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430861; x=1798035661;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZS5yrHVEQsOqi1+x8ysWBNKZ1RTdNsWwVzQIHG0UUbM=;
        b=uNE9jucnNhyEEJK68F0GRtM46G+e4sIPPMdvKJDIrfb7Xy1NM16ugI1ickkmp1MNht
         w1NgnwNuD4GsSgGjeYkkooa+3sJ2/NbqkdfAuQm+aQXruCsfQQdLhHlag2jUChaPpzvC
         E7e8VZP5HpgB5CBPS2OVy7lPKd/i4PDssHf3Xz5xO2tGBAdTzVrBcXlaf1pZW48SHpDY
         pA0YeNHqRmZKjAU2xsuqstlFFshvbTd9rtJYKmd5cGxqC9ZUPZ9hMywLVRf2S4BRGcWU
         jd3koT0GHd/BZLqWsS4EOlGj9Lo3hQGe64TvF6tvem4ZVvBwXnqrn2zXaiAJjdcmIZ0T
         CsIw==
X-Forwarded-Encrypted: i=1; AL+hErHcXWJWwiPU9SFj8Jb4vPCaovpHu1+D+L4wTghJi4DQL1DB5drZl7Vg6tdjQ6dV7geH0mzSgHX2dKAu4Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uEPeT6eDYYYY3rxB0BuL4z57d0BpLBepCauvyrH8jeWOYLFtdb/
	r7LP/j/2J0t7PcP8Ez1FengtoCHLkbNkPZCg639LTk0448ZHy0HwsRIFoOwP6ia1VFMHGgU9zx/
	yh78yxq1MoBLFTLkAfTwxtenATVu6hV02PtaqZx9cXb8vpf0FJtFrtzRS2wmtr2Dnaw==
X-Gm-Gg: AZFdTZfoW9ZPNk2aLDhSJ7d2c2wQ/QmgTPs8bDs5WoX4Sy44+GimcFb6bacmMg2HlL+
	K8Ogd0Lim3ab3D+5rjBFnLzxDMol24NXO1YEjTrq4muzFAmxOtfaZWX47Mz0kVcTrZPFRAAkSvo
	12268s0u2khVsyKfePhTCurh+Zi5EG61Yg7oZvjGAAOHdqVIv1IIUUK3R7iNoxVMFfVtX2y+HRt
	QJGJnt7IVtPk0lIHhPfTk6V1Xrr6XzgXlfQ04hPGTbhsHmWkkuNIYlyy0WFvYi1UGixu03gJ0Xx
	pfruNwk4/MSAacDEhTp1bH6v6HnNbjCjCEWfu9RHYqAPLy89Avi1vUH0VakH1Ko6HJn5ZbTtHkv
	89sNZGa9GhbRPykqfsk3WUjDcn4D/i/34IU1vAl5TZ/vJJE/IxL9vMt0GPLmWJRDxW+TUjMptXH
	eC3F1kCpiv8gAjtr/oQbGnkjyPlY8Ndcdv7ZiB3NVatvk/0jUDHP+jmhK222g/balxsiULa9nP
X-Received: by 2002:a05:622a:1914:b0:560:3344:fab4 with SMTP id d75a77b69052e-5603dceb503mr46913341cf.25.1797430861058;
        Wed, 16 Dec 2026 06:21:01 -0800 (PST)
X-Received: by 2002:a05:622a:1914:b0:560:3344:fab4 with SMTP id d75a77b69052e-5603dceb503mr46913001cf.25.1797430860553;
        Wed, 16 Dec 2026 06:21:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de99526csm6833351fa.27.2026.12.16.06.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:20:59 -0800 (PST)
Date: Wed, 16 Dec 2026 16:20:57 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Maxime Ripard <mripard@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] drm/sun4i: dsi: set the connector orientation from the
 panel node
Message-ID: <2cvgwo74v2wnrfei7ndicl5of2aexvcrq5hmwwxu5jo2tz6ntm@puxt3ndl27tu>
References: <20261101203406.1360656-1-romain.tisserand@gmail.com>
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
In-Reply-To: <20261101203406.1360656-1-romain.tisserand@gmail.com>
X-Proofpoint-GUID: CmzOv2rG581M6IJuQxVDUNWeiRhykaKV
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b229e4e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8
 a=vi0JG3hCgOGJNKvf3Z4A:9 a=CjuIK1q_8ugA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: CmzOv2rG581M6IJuQxVDUNWeiRhykaKV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX86r6UX2lBkap
 68sXCsjK4M0NJxKd3VfjMGxBb8x7VcCxv86Le8J7m+YbF3Xe0BdEXULBFG+IAAJH3Sv3y8X8Axg
 KniI91WqS3imnxtALtiI5wy2UiVZfwc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX9c6xat+x01D1
 tQOy8VKCqLpT1r6y/LxliBJvQZR4U4aPwK7RIbGKcPpOdHWO47rv1pk5bmaX/TXhfff1AOID/xz
 0CK8EKGhCLwL5M2SkgpzQE38KJx7OkMNwgX/cSbr8YJWHZM5le+8va6nTj0zVjkjkCkcbnSFZkN
 c3p49/R0WJVeTXR7//9FWNlAtiX0jufthmDYTcnDr1F0TvM/XFh5qjVZi1238KYVvJlwHUSeiL+
 MrURXgFJPqzC/pOBoCKwCut2Ck8N5tzUcoxN5NM0F4lfcig0HblHQfR9+bLQ4n8ZYexbqzffPv+
 SpxArjvSEz3GtXivuRji9Nplbrc6l8bNEEZHld2P1Iu2LhlFg6otOqV3eEhOopRjkoRt/jcRpcY
 wf9DeVWU3k+zx2Z8Auj1t1qQiP32gm4Z76jHirPI5+mySXuHWyTZJgIGIZVRTualQlogvIIpDRK
 SZ4y2KjKcYN8RzpJoog==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

On Sun, Nov 01, 2026 at 09:34:06PM +0100, Romain TISSERAND wrote:
> sun6i_dsi_attach() only accepts the panel once the DRM device is
> registered, and returns -EPROBE_DEFER until then. By that time the
> connector can no longer get a "panel orientation" property: it has to be
> attached before registration. The fbdev emulation is also set up from the
> hotplug event of the attach, so it gets no rotation hint either.
> 
> As a result the rotation property of a DSI panel on these SoCs is ignored:
> on the PocketGo S30 (A33, 320x480 panel mounted for landscape use,
> rotation = <270>) the console and the boot splash stay in portrait.

I think, the sun6i DSI driver is susceptible to a binding order issue.
There is no guarantee about the time when the panel driver is actually
probed (and thus the panel is available). As you have the hardware,
could you possibly rework the way sun6i handles the DSI panels?

The issue (please correct me if I'm wrong)
- sun6i registers a DSI host
- it proceeds to bind all components,
- once all components are bound, the DRM device is created.
- If the sun4i is loaded way before the panel driver, the kernel might
  attempt modesetting, making the panel not in sync with the kernel
  assumptions.

Suggested fix:
- Move binding of the DSI component to the attach callback of the DSI
  Host (and unbinding to the detach). This way, the panel is always
  probed before the DRM device is created, the atomic callbacks always
  can access the panel and handle preparing/unpreparing/etc.

- Check that we don't have sunXi upstream devices where the DSI host is
  enabled, but there is no panel/bridge underneath. If they exist, you
  need to handle that (e.g. by omitting the DSI component or by forcebly
  binding it from probe).

> 
> The panel is a child node of the DSI host, so read its orientation from
> the device tree when binding, before the device is registered, and set it
> on the connector then.

This works, but it makes it hard to add support for DSI bridges (or stop
using the DSI panels directly).

> 
> Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>

-- 
With best wishes
Dmitry
