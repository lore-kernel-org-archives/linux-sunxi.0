Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762641;
	b=FtnGwd00ayqc5iveYMu22KRx5IZHepSGklcZoIzYBrcbyxzT1ufl68btTkSFl8OnRmgX
	 mJmi2+12YkZzFHgzHuii135QD5Nh34Y2maegWUCN2oDUAAhsUi/aTlNup5SBv3epGKHob
	 5f4uwbg+rLiklcsZvqnzYX6mqJ1ggtfjH6wTpHm59RZg19CBDtyskNF1sNQsZVL72BjGv
	 NTnZRE2MPXADhTzV+bRI0lJJRx0HUO6NK1lByOMqnHc+TzoUXYchBBgkWkjaj9I4qjXsa
	 8clEIcIYiT8Tf0yzwoQDg7vc1JQ3k5yl0qZ8vVTR0NSuLMt3hEKRnSXbqxMfDILSL0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=;
	b=t4j1ae/47AVtL84KSoN+9229MdeV53Btcn50oUpfQ2sm1wL1mClUF6s2rBIq88AnGgQp
	 alx33BhcaZnuh2mWSx5ZI1HEgr1hZw3Xu5ORybmueGJSCJv3+ss3iHfL4tZCYlrOdpjyZ
	 wkjj9rYJ/jB0ttBXXAsQyz9VUPvAeXtZjEAiRw00hfdpg3JYmZ8hiMbywDqxcWwujgZP8
	 XmQnR5iMzLDgq5c27BiMEQeKTmrNME8qpEFRKSKIqb3zfpJ1+1I/nsEjc2tc7PjjV/Ady
	 IkPfP+rVpjQklvs+QAFVeRb5KXZJOwvnMxvYm1vw3CMJJKPGDJTc3xcPz4MNtjBegFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6p28MxF;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A5C606A696
	for <linux-sunxi@lists.linux.dev>; Fri,  1 Jan 2027 00:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46A5C606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6p28MxF
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so71828125e9.2
        for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 16:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762640; x=1799367440; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=;
        b=M6p28MxF1vYgQBf3q9DIrxX8eRYV/gLjc35NSJbON0jCiRQt7QzXbJS5RQJ4H2tg70
         z2pghi/cTKCEDwCofsR1b0b9DeudUpOp8rrNugQpKuP0e4XXLB3K9PvHoV0U0TRGcExd
         ANtA7PHuNCve3D/NSvH+sIEZ9k4B5Mi/b+1Xd28Nwuw1KkwQ+UvbLJVHAjABtTPazZzY
         TMOxiywQU3q8ZPz9PMJxdamhX15xrZmuBEb9WeQFLGiSkBiD0koueR6fdXI4VHeWx480
         SyLeKSRAGjH2QijZVPe3XZ1q0ZymQU+fh3Pgf9scPtK00UcWvzZyu5Qbb7FmIokmesMS
         apGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762640; x=1799367440;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=;
        b=Zept50DfbRQezwDQdYJBKDi/Y0KmcJeSdzFwkbPBbqD8dp7RbwaN0hlMo9z0ma0t36
         AIrdh56+llfV9JicN0e3J5I392Mq3wV7KYUdaKZp4pRONtlkzNoTV06aE0B8dF948czI
         HKnT0FcAmovD/14rhgnT9wK88QK3j3I0lFPD8lW3YNMbe0HsWGnM7AI77NudgXscwrvt
         J5Ff7iVw3+E4Tv7+lgbXJVKF+LbZal1EmwOye5DZwAzkLGW7CXRcHK+OM/1gpugMD/04
         gdE6w1ZjRxGcHXmwBHW3loNWDLdCVS9iI7LXzOldSqR5ih7xqm9tC9KtycADPR0W2BYr
         qeTw==
X-Forwarded-Encrypted: i=1; AL+hErHLePCudcClWiyqihWEtz0ADnALPG6+T3kWPzKS0dQ0UyxETVP/djZjO1PrC9A2P2W812MMrbXZzZ9efQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFZf2h3UReA91zdL6zMmRKNfYPPCdtIaPZX/yFO17mnpP4DJFBl
	mxw7Ez2mdtC25iP+PaiIAHOIR99tppJywKPdxsfx1rPljIqhKoKTuo+Y
X-Gm-Gg: AZFdTZd381kWUT+OQ1Enxdew0yD0FP/6Q/ljsMcLW5DjB/oe+NmgAIFBRfn2sl23VQf
	88X7tf+GsdNbafGUwIhelMNdVBRPhGxO9yb9LrsA6QdaDwwG6EBXJF1wdxNTS2DOpHD5ZAoDtq4
	qguN16uSeVzfFyNGCV0mxapF1dHeVRtOOO/AZ59F/qaXhao9YKKCel/jfSRdd+DBaZVmclQrdUw
	qI9bGoV7OfTVv/iqQzpvf0/1BgtU/NQzZXzHv6byGIMn/yb+dBcMf1MY/12UtR5Xoxh4nLOz/my
	x/YCrrBY0DejT5yYD5x8UH9LCdDgs9iEXQoA/00SGHVlr+UVSztzPvjC29wFmUctPvz4LhgZRBB
	GUnyLh2LBLFMa/eeieBnAv3YJVfouJtQG8BEWm9S0xtU/Nvp0UNV/7FDndK5DwSgeXWf+B/7jnj
	PABJIOV41JKJ+b1R8yASzjXA5qBTP8wRJ3Ih83VfZ/0Yk8x4v6vffLTEsGSllQIMXRhdDyJZiH9
	ILU2rlYSpeADeR7wdlC+VMYJlbLZm62nuiMaN4MOMnzyxDA3zKFqaZnfNgaH85b/3W9/1q0K0Kd
	CoqIBO2XUQ7M3Z9Kmyiq90O427wMhnXxPclWIi0/DQ1E1dR6ZcPOzkHy7A==
X-Received: by 2002:a05:600c:4e8f:b0:4bf:4883:848e with SMTP id 5b1f17b1804b1-4bf4883874cmr49116265e9.31.1798762639648;
        Thu, 31 Dec 2026 16:17:19 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:19 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:10 +0300
Subject: [PATCH 1/2] media: cedrus: h265: don't index the DPB with a
 missing reference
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-hevc-ref-idx-dpb-v1-1-4e0a5c5e8604@gmail.com>
References: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
In-Reply-To: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=2752;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=LeW1y7pQd+JQBy55aMK/TulsWG6DcunpZaUCnDzyRDU=;
 b=nxtg9czP8fL/CM9D8m6xJtxZM+CGp4aqnKUo8qQfdcwXPTbO26qoHPUkphLszXRO3Kw4aw41Q
 VUqf78Pey6mB44QJZLYzXgPkS1gtUCaofBTafATCispKkpZVoninyYU
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

The HEVC slice parameters carry ref_idx_l0[] and ref_idx_l1[] as u8
values, and the core only checks the number of active references, on
purpose: userspace may put an out-of-range value such as 0xff in an
entry to mark a missing reference. cedrus_h265_ref_pic_list_write() and
cedrus_h265_is_low_delay() use these values to index the 16-entry dpb[]
array of the decode parameters without a check, so such an entry makes
them read up to about 4 KiB past the array, beyond the control's
allocation.

Skip the DPB lookup for indexes past the DPB. The index itself is still
written to the reference list as before.

Fixes: 86caab29da78 ("media: cedrus: Add HEVC/H.265 decoding support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_h265.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_h265.c b/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
index f10178106b..0cf459277e 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
@@ -185,7 +185,9 @@ static void cedrus_h265_ref_pic_list_write(struct cedrus_dev *dev,
 		unsigned int index = list[i];
 		u8 value = list[i];
 
-		if (dpb[index].flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE)
+		/* Indexes past the DPB mark missing references. */
+		if (index < V4L2_HEVC_DPB_ENTRIES_NUM_MAX &&
+		    dpb[index].flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE)
 			value |= VE_DEC_H265_SRAM_REF_PIC_LIST_LT_REF;
 
 		/* Each SRAM word gathers up to 4 references. */
@@ -341,16 +343,24 @@ static int cedrus_h265_is_low_delay(struct cedrus_run *run)
 	poc = run->h265.decode_params->pic_order_cnt_val;
 	dpb = run->h265.decode_params->dpb;
 
-	for (i = 0; i < slice_params->num_ref_idx_l0_active_minus1 + 1; i++)
-		if (dpb[slice_params->ref_idx_l0[i]].pic_order_cnt_val > poc)
+	for (i = 0; i < slice_params->num_ref_idx_l0_active_minus1 + 1; i++) {
+		u8 index = slice_params->ref_idx_l0[i];
+
+		if (index < V4L2_HEVC_DPB_ENTRIES_NUM_MAX &&
+		    dpb[index].pic_order_cnt_val > poc)
 			return 1;
+	}
 
 	if (slice_params->slice_type != V4L2_HEVC_SLICE_TYPE_B)
 		return 0;
 
-	for (i = 0; i < slice_params->num_ref_idx_l1_active_minus1 + 1; i++)
-		if (dpb[slice_params->ref_idx_l1[i]].pic_order_cnt_val > poc)
+	for (i = 0; i < slice_params->num_ref_idx_l1_active_minus1 + 1; i++) {
+		u8 index = slice_params->ref_idx_l1[i];
+
+		if (index < V4L2_HEVC_DPB_ENTRIES_NUM_MAX &&
+		    dpb[index].pic_order_cnt_val > poc)
 			return 1;
+	}
 
 	return 0;
 }

-- 
2.98.0

