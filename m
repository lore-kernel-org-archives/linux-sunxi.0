Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762644;
	b=HbqMOBjMmrQBkEi0wYMRCZ2RclIh25YbBPLix9wxzwjHbMEeWGXK2rGDT6Qa9AKpg0ru
	 NmpbgwQbLuBxcW+nLjRlFHK2yoHnqLqzJWLMLbSw0zz3Q5+mCzLsrCANTcAHjtJCmU3ry
	 YvbfUt51vCEoC/VTx0MbnqHEQJXd7yCpOKq8A19L+YvnOwet84cnsfLbIWjiHwI+slB5N
	 6rdKMzoOIi1CmQx1jEH6NwwUG+lSVScML5kvbVnQYP4wlCb5qr7ldvOPOhG0mshYUzSEP
	 BXrbVCGI11FtiAe1uc5B9D2I8ErPkAuz33lO10A3/PxfbbTNOegyEMd9CXosKckL4pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
	b=ZrXw0A6chGy3Fq4HAUmJ6gFc1NWYwCugtZj2tCxcBCy4J/1RHrhq4Ru5902kwBdRnKyt
	 NQgN1lbN3ltubmZMIvR3USb9SLSo880aFNH5SU8ZFvb+J2RR3DKtotKKz4UYF5O7XetBK
	 pUUy7TxyqHhL5A1hNXqAoXCBRVcDntVL2hR9alX1VvxRBp8QASuAOMgxk3bUchvw+Uska
	 Had90HUk9NMmNbs1nge0Fx8RV1+JXGiQ2k0nVoqLLGdRoi+7pWJchNb0oLZiDZ5W8K1kK
	 2w60AR0jzaLCwU1TQAxoaBM7lKIlfnsg6pHmpLqkUm5kSUq60lFZrmDLDuVMQ8dGG0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4gaUxve;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 608A1606A698
	for <linux-sunxi@lists.linux.dev>; Fri,  1 Jan 2027 00:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 608A1606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4gaUxve
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso3542762f8f.3
        for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 16:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762642; x=1799367442; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
        b=E4gaUxveHfR2pgLO3l5lYidyCzOUnmlg69XYGDZ9xJ3K2srIaTaeUKbN92zTNyN9Oi
         XSUUERbjOUTzPXMGKKJDUkmdd6DQb0d7nT/RcClbSI+Kd60HtLcEpjDPhEck18RMHXzB
         +Ni2Ke4XAK8R1f7xZvc28xbNbbaSBk7S/1iOHZN80P8D7Bti+IBRj42Z0ouIKk20qr6X
         xJNpa1S+3A4W341TUu/MwiKy4QcqKFWEhIWiraQRxRU1ik2wZ7SqnQv7LerucZ0py72i
         zOHk2dNYNPNvCBYDj/zr2213ahfKFIVLRQWu/0/Wm8FKDJE6yARkkualurBT0RrI6j0z
         lHWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762642; x=1799367442;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
        b=TV2FZG+eWJVa9B6z9Lc3LG1QTS4YqDLflchNBvASG8EuVwGrr/nDV29T5PRYLmXlWX
         LFEWE/oKyn2rukSCfihPE5poeH17xaBLf8y+EqRGs91uSPZhHrzwfmQuAtNYgouDFA5a
         uoYoiUHBLYnXXZMZOpi2r78ebsFZnO/9dqhTE9b3mfd9dsusRocFqOUX0Q9t4k3AbOAJ
         JaEQRFucgya62/s/ROkWy9mP0f/soAJ/mVTPUKHWZHXVcAowODYUOf4hAch7m/2boojC
         62eBE5QC0MGXp/r2dH7ukHig2jzrfZmH0H1L8wkwLQCsdS4M8Xk5vM5wmstAV5+dD2KK
         cX2A==
X-Forwarded-Encrypted: i=1; AL+hErGWJbKTsYJKvjm54nzObZXT4srhjng4+508Ip3qoLe4yHXLhsHTYbbpnMTiE6a8xP4w5puuC3lSyWG6xw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG5v6GV9MvPj0yB7aZ65atO8fLZkBT4OS8Xd8jG61Xx9gDeCvHA
	WXgTQXpLY81aMo/9WgLkTFSMnWDHiQSVxcIGVdK7iTu6BOdNHZY5jZB9
X-Gm-Gg: AZFdTZfOv9vPCTC8ONLK6GY1utdDR0pVJXvjU16gvDloyFxockOLj9tVhw6Bd5sHmJ5
	vTvdSDeWREwxsJR3UiTwnWySIfViRXnR5dtvhjVE67KKqFHEPb7Fdi788R0k6tURHJZWOG9MWHC
	Pwf9VZAMz2lXYcp5pdE44AKbIJ4Pm51vG2ATOfN2RvGz+Eikdsr/9uFgxWLLzYhnXJ2/Idgm8k2
	pEzPQChiv8/k4qMNcqPxcQV9wVpj8SmfGgdjHJZNiLVwsQQyg86IW6kaFU8v2F6YmZefAzTwFvA
	Wn3pkRwwCuVVOurdwBeh7kI4goWq13GY9OAIEaeVw05u9C0S3hWT2cgMDnIotOf4Co07ngbQqTw
	HlpCHU8Sl4zqpJAPDbQTIco38bdDBf9Na+I4gYneCCokDprxpnqmZukw1H4QbYUqPi3by1e8lxU
	11m9OHOq54LPEhitEK4SWdWkcMO4/dmMkUpa/IBuD75aDg8jyXkLpIS+RsHT1ShxphIoIr5VirX
	jy7RP74tVins2rqzR0FkE5RId4L6PxAHPr50FT7O+1ByvPLukGun18nfHPzKfZg9WH557L/fyZK
	fD9tWpHw4hByGPCRFM58LM6UD6g990memCn0ybjojxjWoCKEt+/IRT1vJnL91rUZklA5Blnck12
	1920=
X-Received: by 2002:a05:6000:184a:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4effe8c3a0amr51625477f8f.15.1798762641792;
        Thu, 31 Dec 2026 16:17:21 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:21 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:11 +0300
Subject: [PATCH 2/2] media: rkvdec: hevc: don't index the DPB with a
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
Message-Id: <20270101-hevc-ref-idx-dpb-v1-2-4e0a5c5e8604@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=3027;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=7gRLesle9ovbJyX+iIds9CcYaxyUmIkplf2qQ/BuAuU=;
 b=wEtMSwonanbB+hfuHnnMQb3o3mBdsg9dc1JOyd0c5NV4JkpmlZUTQJlQBpXaNRpXAF+zIcAxV
 hBmTqNA3UegDj6cb5au/OTXJrMHixIFR/fi2mej5XrNaC6WtWqKA5LK
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

assemble_hw_rps() uses each active ref_idx_l0[] and ref_idx_l1[] entry
of the slice parameters to index the 16-entry dpb[] array of the decode
parameters. The entries are u8 and the core deliberately accepts
out-of-range values such as 0xff for missing references, so such an
entry makes the driver read up to about 4 KiB past the array, beyond
the control's allocation.

Only look up the DPB for indexes inside it, and treat other entries as
short-term references that do not affect the low-delay decision. The
index itself is still written to the RPS as before.

Fixes: 3595375c2301 ("media: rkvdec: Add HEVC backend")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 .../media/platform/rockchip/rkvdec/rkvdec-hevc.c   | 38 +++++++++++++---------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
index 88e90c438e..32eb6719f0 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
@@ -338,26 +338,34 @@ static void assemble_sw_rps(struct rkvdec_ctx *ctx,
 		memset(hw_ps, 0, sizeof(*hw_ps));
 
 		for (i = 0; i < num_l0_refs; i++) {
-			const struct v4l2_hevc_dpb_entry dpb_l0 = dpb[sl_params->ref_idx_l0[i]];
-
-			WRITE_RPS(!!(dpb_l0.flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE),
-				  REF_PIC_LONG_TERM_L0(i));
-			WRITE_RPS(sl_params->ref_idx_l0[i], REF_PIC_IDX_L0(i));
-
-			if (dpb_l0.pic_order_cnt_val > sl_params->slice_pic_order_cnt)
-				lowdelay = 0;
+			u8 idx = sl_params->ref_idx_l0[i];
+			int is_long_term = 0;
+
+			/* Indexes past the DPB mark missing references. */
+			if (idx < V4L2_HEVC_DPB_ENTRIES_NUM_MAX) {
+				is_long_term = !!(dpb[idx].flags &
+						  V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+				if (dpb[idx].pic_order_cnt_val > sl_params->slice_pic_order_cnt)
+					lowdelay = 0;
+			}
+
+			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L0(i));
+			WRITE_RPS(idx, REF_PIC_IDX_L0(i));
 		}
 
 		for (i = 0; i < num_l1_refs; i++) {
-			const struct v4l2_hevc_dpb_entry dpb_l1 = dpb[sl_params->ref_idx_l1[i]];
-			int is_long_term =
-				!!(dpb_l1.flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+			u8 idx = sl_params->ref_idx_l1[i];
+			int is_long_term = 0;
 
-			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L1(i));
-			WRITE_RPS(sl_params->ref_idx_l1[i], REF_PIC_IDX_L1(i));
+			if (idx < V4L2_HEVC_DPB_ENTRIES_NUM_MAX) {
+				is_long_term = !!(dpb[idx].flags &
+						  V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+				if (dpb[idx].pic_order_cnt_val > sl_params->slice_pic_order_cnt)
+					lowdelay = 0;
+			}
 
-			if (dpb_l1.pic_order_cnt_val > sl_params->slice_pic_order_cnt)
-				lowdelay = 0;
+			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L1(i));
+			WRITE_RPS(idx, REF_PIC_IDX_L1(i));
 		}
 
 		WRITE_RPS(lowdelay, LOWDELAY);

-- 
2.98.0

