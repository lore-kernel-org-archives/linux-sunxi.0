Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184897;
	b=3XNxmAoxQbmN8hgO5b4ZeburI9fwGqB692K3gvwzCSWOTFl8Bu1vF19ZnSkCtVKzb9XF
	 9oVlEM/3+gVhHPxyMVeCf4TFKxjxsQGs4pju6KXFzMQ/xIVNTyHs4NZcCMIgmMrxUclG3
	 UmFQv3QGHloH8WoO2edShOGPfd/+njU00PU6t5vlZAdbFCt9zCpXht/++XrxT9/9CCWAt
	 sAvkLXXIV0zsUg4Hk6Y3EHesdutteC+8yucP96s53Fm6+HL4LBTIAzBqei+5lTUuhqSlN
	 UAxObCs05rjtT8gunPtMvqmRI6LO2cRciHK819SkNatK8VhjwBfv15Izp1tlpK8mUUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mx2F3IbRs1oY5vDZATRtfVplzQlXWyGgwxMxTKx8fFw=;
	b=BbSWvRnS3leQP4elooVbWCmdOO2dvA/7CygHH4rfOd+vVCGp8auTfCZkSjzyGRUojbsL
	 SD5++uAy1/JHiynCWyDmqkEbUysl6NR/OdcerCTfCazAXdx6YrzRl3gWONiTQXx5RYzkS
	 vU8KwvrRyZT4HtG9fvvHSlJNg4PurPNocZktg4pRg9M1eO/NN1mIhH8MkgGOUkgw9O1wx
	 jWDvVz8lX5P6z3r5gvOHZw9IiFEJc9wxubaJ1ZhHsrGYIzVJUF8vkmjc67qPFSDRjU7yE
	 tyFGIScYCNj3Q912+DL7OEjIGOoR0NR25+QFTyS/fpb7SEtBXg8bboJVPfYm0mJFclw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gez4l/kn";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9AD606A324
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 07:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B9AD606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gez4l/kn
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a456f1491so399096eec.1
        for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 23:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184897; x=1798789697; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mx2F3IbRs1oY5vDZATRtfVplzQlXWyGgwxMxTKx8fFw=;
        b=gez4l/knvkqbx8BhKnkapPc/sTHHw3wv/b0PMp21LhIC+giF/gHbwGlXKv5/aj3WHM
         pAY8eTjW76jyIk25jvucWL18G/bTz7488rVeHJ7Uq21ZPkzwUEz0dQN7ZJNYQiVpcwmv
         kaFvD0J0/9kzwAqvZQ3TCU4GdSy4DsWxaYD66EULt5EBLMGJcQqZrrHGMsDpnf2pS9BD
         21WNGdcWz09aiKAtrUbWUGf9vYdI3wiqDpueacQnzRdp3B6dG+xTqyxx9C58tgGG6R6v
         RCCIhdzCC0wnh1Unn9leJxTHBJjWIxD6Rkm1hrn3ArytLPcMAn+GShDmkK6Sjf4LpYF8
         Nutw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184897; x=1798789697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mx2F3IbRs1oY5vDZATRtfVplzQlXWyGgwxMxTKx8fFw=;
        b=qcSFWHc2YJVFxkzlJzdtAYm4EcUNhpSR8NK/BEfqT/tx/cHaVSuxKCPqahqJRV4KGz
         ClyS08g0w6K5M4VneV7sqdXP6fx0mp/N/VfbwnUHKXz3JbxbHPZ/bNkOoCWEW38yGfwu
         T/h30mJbxyywajXUrvOPK9lzuXDPsGQ/TKfXwn/TEngVnmevy4pTtQH1mU9O/3hiuKWg
         ZjowXN/NZr1+ebATVcH52o842JC96gjXl4pHB88roi5rEoBDAJGs7aD+SeyfD4/FmGCl
         +etJkeCR9jYuriEYAKjeM6XfFt7sWMdHxof6udIc8KG8PmVz4aLaVlQFs3NFLddGGBoF
         pE6w==
X-Forwarded-Encrypted: i=1; AL+hErEgWrE3Ys+QwnVcG+eDwOIPCm2a1I41VSqTqjvx8bsajJWLfGToSlYy2IGN8nVXCKlzw1lzH43vk4FBeQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFTejMdWW5nFx7lavDWgIACi2vGQv//xA1y4+hzkIGhup6nxZRD
	9rY0kGTOxnFXFoTt+CX/8+MdF5MX2mkEw6gOHtQfTAS4i6XyTwE8Yr8qZEl7srxh
X-Gm-Gg: AZFdTZcrqPPhTcoKuheuquftmEvJE7KQqaKIzuyjFCsKr283tqViB5ymyf2906AYt/V
	EYJTTPjoFaODNef5jl+uY35DtE7GWmLJTEdcD9whDSbJGzEtw3vYMoTaW896Qps5VdKavcZzmd8
	D5MrB/XzY9STn5u7ZUSsZG7T8cyxbuwHKMoiFPhV9OyOB+/qPHr/ftLTL3pYJtlMveX8M6zgcqq
	nJp/NehzM+eQ5JU6F1IbhBnMzUQ2XzBFLBCtTFqA1kQYUBJR3QdD2qDzEAuEyJjFA+6lzLTME0o
	OlatQ+fE36gz3BGXztO/c99Qm1n0+eFIoTbwsIrL0uCHV4IX5EonHRPoK0k/OakRK7VBGcdn3wC
	F8LvA53V8A3e4OZDHfYgiFI5EftG8O5ZCpyVss7p+N1ws77j8I9HPcS0UCDGQugf+iSRx8O24nO
	jtNlWo6QFLIPA/mouJcjeQCAdZNZfIdCDv0FmoT1cX48k4NnBdJmIAmGVQLtXMTDAZ932htkRO3
	hPA/extg6yCUnYqSY6tXYWBSnbruwozlL4CPjNVmyMEe/min1KEhjADkbsVSyCmeIOTQn0a9zOE
	Qb7gB55r6Xk95M8Aq1hLccHcRnAWXHigJDl+elJkJbyyJw==
X-Received: by 2002:a05:7300:72c8:b0:386:688:7f25 with SMTP id 5a478bee46e88-38b182df476mr15173811eec.18.1798184896395;
        Thu, 24 Dec 2026 23:48:16 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:16 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil@xs4all.nl>
Cc: Alain Volmat <alain.volmat@foss.st.com>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-media@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/7] media: sun6i-csi: power off on remove
Date: Fri, 25 Dec 2026 14:47:47 +0700
Message-Id: <20261225074749.299670-6-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225074749.299670-1-congnt264@gmail.com>
References: <20261225074749.299670-1-congnt264@gmail.com>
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

sun6i_csi_resources_cleanup(), used by remove(), disables runtime PM
without powering the controller off if it is still runtime active.
pm_runtime_disable() does not invoke the runtime suspend callback, so
the module and ram clocks enabled and the reset deasserted in
sun6i_csi_resume() can stay that way after the driver is removed.

If the device is not already runtime suspended, call
sun6i_csi_suspend() and mark the runtime PM state as suspended.

Fixes: 69b80659a728 ("media: sun6i-csi: Use runtime pm for clocks and reset")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/sunxi/sun6i-csi/sun6i_csi.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi.c b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi.c
index af2a32c226a5..de01a59bff24 100644
--- a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi.c
+++ b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi.c
@@ -313,6 +313,12 @@ static int sun6i_csi_resources_setup(struct sun6i_csi_device *csi_dev,
 static void sun6i_csi_resources_cleanup(struct sun6i_csi_device *csi_dev)
 {
 	pm_runtime_disable(csi_dev->dev);
+
+	if (!pm_runtime_status_suspended(csi_dev->dev)) {
+		sun6i_csi_suspend(csi_dev->dev);
+		pm_runtime_set_suspended(csi_dev->dev);
+	}
+
 	clk_rate_exclusive_put(csi_dev->clock_mod);
 }
 
-- 
2.25.1

