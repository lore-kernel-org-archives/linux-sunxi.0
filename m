Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381489;
	b=EClAIzmt2VJMs37KGrdD4RtdRQsVJP4P36iB145SWZMCS6Rln3o6ANIHlseKjq365xcT
	 t3MPXRYDOY8/1fydL9xKerIhG8eyifvljx/lnBeLGkgd32VOQgjiyjrx5rQphGa25s/Hs
	 ePNKpxXQDSpXts23SQIpbzXv/J/1X9PVZl92XwyNROva4omvHEnpWTNx+0pYnGX+qZUjD
	 E5WtHWWV+u2T4OvlU14eTFLRlklnbo3drpLo75vfsH6iDZFWXxuZuXnacCMq8vepksYcf
	 xV3a96uvgg/4DJOAdQnMlUuA+aTzx0e2wRVXPmbcwQhaw1HoWQjUoyS0fhy+UYWfPbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e0lMJxcY3WWTKsNPbUrATiCHKaBVCw4kfInwHIufOs8=;
	b=kBWSUW6HM1tacmouihY/RSwKJcaxSf7FFQS015u5wDmk1hP0uFqHTHynu8AoLmxLklPo
	 y3G39UoZ3UQ3dlARQ/B2Q/KRHCK8UjLpZHLjhwl6MdZ37bD5Gx5DWSui51KWwZhHzjHgS
	 9rMUHp9cjfWGoMDF6h6vBxgqe4wGm+RR/XWi4lOKOqdr17sBrsq8Ua8DbQIJcGnvMSKzT
	 HK9865nKH+iWUp4IFdKhuuTYZX6haWlrXcaT+Lc0iaF0O7SIDpsNVDyQwgS4E620deyjx
	 Lst2inoicSY7BrVa3Ke7SyV1CFwsWEjxn/jAlJu+lRdILzZSV6WBvfIMSqbnkjO+q5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vHyA7+5E;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A709D606A33E
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A709D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vHyA7+5E
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c84abcb549so633214f8f.1
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381486; x=1796986286; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e0lMJxcY3WWTKsNPbUrATiCHKaBVCw4kfInwHIufOs8=;
        b=vHyA7+5ELgx7kzhAAZIgztikSkZMwRopf0U8ecpU9KdaTO9vmVict6V99B30dEwQWP
         /wdm201XNQYQL/AHHFS0FKlOf3qVqVrNEmKE+KILU0yWpDn800SWXDHxvs0GwTu9akM/
         hvk4UGINiK0J8lwepcvY3HYwNHLXf/5KyZ7EQBpjOrtm1mDS0At9quEFTq7JkfrfU8qG
         VvswOWFVUC+bPA/knfMCBh1Xu35pajINNzzp7RIOwtOwiLXXe2H9P/ProBYdURw3L+y2
         tiZbZFcZOhMjsteFEl051OX/z2Q+NE/mnWBZOAKTnT5yZErcyDZwazAdPXKbjoZlvt5T
         +plQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381486; x=1796986286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e0lMJxcY3WWTKsNPbUrATiCHKaBVCw4kfInwHIufOs8=;
        b=ZUwEeWeQ1vMFwXBhZqTPBZT1vuuntOx425wUkTU+lxryioiGyAomTMp8Ry/FfWZUJh
         nkMO/iE00ttxSRP+Ja4N6e/Adg5+u8xpC1nshJ1Mk05wCF96sxY1UHQOCZXroUogSK1K
         cOgUAhEeD6DiAXRwew0vX7xPTwEBwB5OCmbSRYBhT/dZEFnln5W1MXQ8yybU0/Cd2y11
         ymdnsKo2BbYBua10YlRmHfZj7JFxe6+lucCKq/VBX9NBOO2klYxKa1TzitILQLc+I/cQ
         JVos6rmzz4blW6NUkFxPITCq2cvMkUTIL717Kue4U6Mbop/pSayjLC6p4RPQaMtuwZpH
         Ez3A==
X-Forwarded-Encrypted: i=1; AL+hErHL9YV74jMLBk2qpjzASbYvuY53yYvaFtzu72kZQ3IipAMCIGvnVaDG6ikvoWGeqzpLFx9qQg9bblhjng==@lists.linux.dev
X-Gm-Message-State: APuU4Z+/zTMbQrvaE1XikJNmvROR2oV3rPfwlQXHgI4mIHryN1Wqe1kE
	OexpEJhinA89Eg82EXNL+DFDBU5e3+8xyDPmiY8ocEaUUQXQqv0qHPiA
X-Gm-Gg: AZFdTZfERskkP1L3UTUpMABGL7vSZ2vv4mO5r2ZzxglAlgTi+eDlIYBmbCusx6jdQ4A
	BoYgv7D7LL96a7TS5o3d/7oHy0yuHNWUEasA757x36gCF7Evh1m/ViEuRSX9aFngi0v88W2m1OO
	cdRtdSgjcJq8dEUS25PVlBJLcTM5+3/dsX7uUuwNg8ev4QFWWS+VL65kfe02GWcBUsefaUbTLtM
	lH+2EERQ0FPoU61QEz0qX6FJt8kg5+YS3oilVEH6GzIYYvXK0BbVA7wDtfBpMujNgW5PdHjEHdK
	cXVE3UqxJCICsUHWXFkcPD/A6RUpgxYWRtDV0CYWMtHKSOeq5Ll5qK7OUMjvZtz2rPtX7bnbgAu
	XifAM0lRiR61Z1CVuizEduvi0acrgUydShyzqY5Elybx3IbdVTYJYu8vQEG8+zq9qSVq58140Un
	jcKc1Dst/ysyyJAFaky5qxqTU1F12Zr5VBpe3MOG+ADS3RA8bj+xKHrQj6VPWEBndWC3xVsQY0C
	HKnaDuSxrYwbR9n7vjVlpIa6ktyfGZUqaVyezbuyJR0Uq6vR/BSHxRG8HdHY7C/Vl7VNxHBsvoH
	fVvQWBtItxYm2FLIwtjA47cE/wD2QN4M+n4J/zlvVuAi0HWE2a1FOzN6K3H92TSP5HoxbKuv7td
	fhdVHLf7MZDlPB5q4MiU9kFu6YB92Qi1W
X-Received: by 2002:a05:600c:1da2:b0:4bb:8701:a2df with SMTP id 5b1f17b1804b1-4bbeb895a79mr29938375e9.17.1796381485965;
        Fri, 04 Dec 2026 02:51:25 -0800 (PST)
Received: from thinkpad ([5.211.179.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac245sm41159185e9.13.2026.12.04.02.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:51:25 -0800 (PST)
From: Arash Golgol <arash.golgol@gmail.com>
To: linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Cc: yong.deng@magewell.com,
	paulk@sys-base.io,
	mchehab@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Arash Golgol <arash.golgol@gmail.com>
Subject: [PATCH v1 RESEND 0/3] media: sun6i-csi: Improve capture and bridge
Date: Fri,  4 Dec 2026 14:21:11 +0330
Message-Id: <20261204105114.23758-1-arash.golgol@gmail.com>
X-Mailer: git-send-email 2.34.1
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

I'm resending this series as I haven't received any feedback on the
initial submission. This series improves sun6i-csi capture and bridge.

Patch 1 fixes sun6i_csi_capture_format_prepare() to align both width
and height to 16 for NV12_16L16, as its 16x16 tiles require.

Patch 2 adds vidioc_enum_framesizes() to sun6i-csi-capture, using the
same alignment.

Patch 3 removes duplicated mbus codes from sun6i-csi-bridge. It was
posted earlier and carries Paul's Reviewed-by.
Link: https://patchwork.linuxtv.org/project/linux-media/patch/20260527124552.33815-1-arash.golgol@gmail.com/

Tested on LicheePi Zero Dock (Allwinner V3s) with:
  ov5647 -> sun6i-mipi-csi2 -> sun6i-csi-bridge -> sun6i-csi-capture

As ov5647 only outputs Bayer, streaming HM12/NV12 is not possible on
this setup, so I did not test real streaming. I checked that
v4l2-ctl --try-fmt-video, --set-fmt-video, --get-fmt-video and
--list-framesizes report the expected sizes for HM12 (16 aligned) and
NV12 (2 aligned).

Arash Golgol (3):
  media: sun6i-csi: capture: Align size to 16 for NV12_16L16
  media: sun6i-csi: capture: Add enum_framesizes support
  media: sun6i-csi: bridge: Remove duplicate mbus format entries

 .../sunxi/sun6i-csi/sun6i_csi_bridge.c        | 12 -----
 .../sunxi/sun6i-csi/sun6i_csi_capture.c       | 45 ++++++++++++++++---
 2 files changed, 39 insertions(+), 18 deletions(-)

-- 
2.34.1

