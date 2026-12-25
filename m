Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798215687;
	b=hoDN6VlBS0b00jDGWBlnbgrqmRjaIeLuEnq13QKgNUxTNXyoikVTGw2Xq7A9rScHL6E0
	 b6e+w55f1oP0M0s/tV5eLx2O6agdWw+nVfAHDIv6Fih1uCUocd2wsJq49cTToXuzF9RYf
	 QtU61cZk9jp311b1Qp8Xlz8taKQunpjs8Tam0bhcVFZQ/7eLP1rWhA9nmgU0iatowmi+9
	 A2OkMVxpRjilK852+vaF6P3MGp9YoydMfJpJkqnxXLcKv68/e2e0nqeM9HNiHWKSM2XT8
	 PFwHc5WlEhBJRz17Tejj1+FHrlAP3u43iA3JlS+z3zvD607ulTewxjGFSkHKXK2w/1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798215687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=W0vMmI1clLMzwGO5Pa6geNf71DsOSE8wRsgWLgxvRpY=;
	b=kwd/eQBPVP4j1Od74SOk6RwqTShvpzLXmzCwOgfvvbDDUMytObaOucDLHWL3SvvxNV6F
	 2Ki5/aHZWXTexx/DNfhnxjqJp5oPiIiNhTHB1BPU0Fu/g65hLfk3UBWfRccsxay+6M/WU
	 JrC9EfRa4EIyFfyHExu62ZBAPHN3XDLM1UzFzDBBjS3118Xh4zeYI1Lq6mmHpybcdCxoZ
	 JPpngNGJBACclNqETT9ju/89O1e8+9JVv/fPJA/eHaWMw0r5+K28fAm9O1DfZft/Vn3pr
	 i8x1zLu10V8brFudy2XYXUkMg19ZZcuaEwFUfW7MWxVpBhuRPIAWENe9nL6DhJr2YDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vbeoEMjO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89183606A31F
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 16:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89183606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vbeoEMjO
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so4402161a12.2
        for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 08:21:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798215685; cv=none;
        d=google.com; s=arc-20260327;
        b=QK348LsZe7Jvf0dfvu0Lkwzozqor0X3OOFYsTKBDFyuJXWXjMLDaEqcmHs87uzKTSm
         6/KycPB4h1P+em2hywUwV3ygra7bvWM4TAHtPCxVvhvINUdcl7I6wsuvUyoxpeFEQ6LW
         cZKvterUvzFm+yxtoxRR+c+QJM2pMneZBTrK3m+aKafzb7cvJD0oNLmgIaP7S73Eldaz
         dOPE6HtB+NYrho8uK0Mq1nD8olfFRswI+hsMOdsVS/ClJpK4AF+NYQWo1W3cAQPnxgfx
         PkE2HfKh84eRdFyOzBkQt9HpfsbpFLyyiYhPy8mUMPHmsbtcA/mTTNDyEzejMV3K+SKl
         Bi6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=W0vMmI1clLMzwGO5Pa6geNf71DsOSE8wRsgWLgxvRpY=;
        fh=FARSQgYeUySu42vRL1psgMzD9sRCpfDTgcIPbUc5a7g=;
        b=R263hogEaPD7/NawW8FPS0LD3S/36NG/RYb5MgmhKk/XnbMu3UclL382qO0YUvu6q0
         v1u94rlWYhs37O1AbWwFM+4TWSF0x7lm9nqjmY8Vq4DiEuPcIbJl7zIfBsAVxSuV8nlc
         78OPcke6qyGkOrfivIcVoJAyrdOStkuj25vSdrRJ3KnqOJyXBvYa1QeyXRfjnU4Ede7p
         K92sN4zH1sHVaY9M6b7awNbVNSCD5MP5CNWdGOdRGrse5D10AFi6yLf8voZzpoWFk6jQ
         hLY40WsoEBzKqSZAUYAnM/4Z+5jMmy9bEVjoHv12oRQSvhidUk7VWbVQGly4tjnDl+78
         YmKw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798215685; x=1798820485; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W0vMmI1clLMzwGO5Pa6geNf71DsOSE8wRsgWLgxvRpY=;
        b=vbeoEMjOHGUr+IJUfm9bEDka9GxkQeUqINmcCpv5z/A76nJ52HxnlpGSrgEAEjeb9c
         TrRPJEmfe4l1pTVAYAhLQgzBu9T/5n8UqeYAX9lYb8zfYenEU9fItIwBaIG2syJPJOvp
         7U+0s2IeQZ4vZkHS9dK1opiSi6vM1knHSy027gTdZv19s42aTrZ5X4hYQVJdUfiLIMox
         UxCZ4PWuBESFYeTnBIirqysDVZl6uwX2iaDlMh3LyAdEAEVdrsWoVcAL+dYrPaLgIgPy
         /BMUrXdRpFoZunMOyjPW2GZNhHxkPAXuEeOvbnSLlvlBuFYuE9e0J7dQg9g//1Cg+Xvr
         St7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798215685; x=1798820485;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W0vMmI1clLMzwGO5Pa6geNf71DsOSE8wRsgWLgxvRpY=;
        b=rhPEcWILqxSNMRHjE4ImLhUj2N00FynaaFv7EX1qTXAoNLEEkZQ03TFEavAgbss6xW
         Gz2zqjUdzr1d9cXkoUAzybQD0X/ylWSNZALbiZO2ZBsw46/TpCgZWJyoR/mQ1FJrBfqY
         87/yvsY42Acnsf5OJ2kbirWFDPJAS1Rpi69enKio7TpL3YBeYaB0wetuI38tvbVjd1Bx
         PowWhvSYEHPE6JifG57awXv8xxknpYKqmO8ryDo9xq/V/F6FehAHK0ZHo8k/f529M+D7
         QPHokxqveiO0TGzOoVba2Lg/ue4iSGkHfJCbg/ns9olcUk6KUADopf2W4A/PExrCQP3g
         AWfg==
X-Forwarded-Encrypted: i=1; AL+hErFLcW5WHJ66wDx3ecMkO0M4e4Oyu7GrSs/elvUx0pQUetmZ8KfCLSbZmi0boLDM4XZ7+VosNEPo9wueFg==@lists.linux.dev
X-Gm-Message-State: AB4q+uELn3QaaFo36yBe+7wr/I92JLcHzVk0PVxRIElFJgYtCUp4pSWj
	ki1fQErE1EFamWoIcik7M5gpP10ZkVReHbrEaaMcGQKDHfF+nwWz8YxcCOASiJ+Auj7qV3QMjGW
	bYCpvewFVmQr/zp40W81c8vfw1WiyXHU=
X-Gm-Gg: AZFdTZcb+8yKoTSyu6LnBBynTeAl5jSCuZzrjlWDC5XLnRbcr2k82mx8EiFy9dwE1Ms
	lLbbTfUXODopk6DOjRi2hVeI4pVIJDvPQMTiILvjoc7hz3LwrCHOiUm+fturyJ4fZA5FRJn7jIK
	Rqyz2Ju6VSfZtr2MVwJorJ0cwWc4jZitolMeAE9AMIOoyabz4scKpt7bf0T5zFWgehwM+VcCieO
	QqmVhi2Zja2pg6HwPE11kMQRPc2yxsHncfQDQgQMBF3H0ee2LEcrlkWCreIRkWCLoLNahEKBOpo
	hDquiCdqdx6/+Z7W+5oPe2Kn/w67BLQT/JWO0tNwTsXzZZbm7jEGP3B/G5qv2k4xtDIbubViYbo
	ukGCT17em/MtexuTrKvoMESmuhLT8+Nw66s7Us+9Fp877FKMOXCUNYYuAqmZ1aC386B6QSlIakC
	4gSKn2LCSpdRkD4e+nclLl7ogJBNvqZAWZR3Fevm8WrD/oJaoWbc9WjVWxzrOHpn2a19A8iq2bt
	SlK
X-Received: by 2002:a05:6402:3554:b0:6c5:54d3:abee with SMTP id
 4fb4d7f45d1cf-6d2ff01b7a5mr5741894a12.10.1798215684653; Fri, 25 Dec 2026
 08:21:24 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Date: Fri, 25 Dec 2026 13:21:11 -0300
X-Gm-Features: Aa3M54rQ6x3jOWQIGoyl3o3PHpxQmjkYVrbkq36CepZXFim4P4AmCyY7o892QCQ
Message-ID: <CAAc-3vKjH8vBuLmgP1KV_MLTa9yGXVyeTsN0RXVi-ciM+Jv9Lg@mail.gmail.com>
Subject: [PATCH v2] phy: sun4i-usb: don't touch PHY0 from the detect work
 after phy_exit()
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

sun4i_usb_phy0_id_vbus_det_scan() drops the PHY0 mutex before it
forces the session end, sets the PMU passby bits and re-routes PHY0,
and doesn't check phy0_init again. phy_exit() takes the same mutex and
can finish in that window: the work then writes PMU and OTG routing
registers of a PHY that was already shut down, and sets the passby bits
sun4i_usb_phy_exit() has just cleared.

Do those accesses under the mutex and only while phy0_init is still
set. The extcon notifications stay outside the lock as before. A
work that was already running when PHY0 is exited and initialised
again may still apply one sample taken before the exit, as it did
before. The run that init queues samples again and corrects it.

This race was found by code inspection while reviewing the PHY0
clock lifetime. It has not been reproduced on hardware. The change
was checked with an interleaving model and a W=1 build.

Fixes: 1aedf3a7a47b ("phy-sun4i-usb: Add support for boards with
broken Vusb-detection")
Fixes: 3ecc25e12f0e ("phy: sun4i-usb: support automatically switch
PHY0 route to MUSB/HCI")
Fixes: e6f32efb1b12 ("phy: sun4i-usb: Make sure to disable PHY0 passby
for peripheral mode")
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
v2: add the three Fixes tags. The diff is unchanged.
    v1: https://lore.kernel.org/r/20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com/

 drivers/phy/allwinner/phy-sun4i-usb.c | 34 +++++++++++++++++----------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c
b/drivers/phy/allwinner/phy-sun4i-usb.c
index e2fbf8ccf99e..097dcd3e9e75 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -633,21 +633,29 @@ static void
sun4i_usb_phy0_id_vbus_det_scan(struct work_struct *work)
        if (id_notify) {
                extcon_set_state_sync(data->extcon, EXTCON_USB_HOST,
                                        !id_det);
-               /* When leaving host mode force end the session here */
-               if (force_session_end && id_det == 1) {
-                       mutex_lock(&phy0->mutex);
-                       sun4i_usb_phy0_set_vbus_detect(phy0, 0);
-                       msleep(1000);
-                       sun4i_usb_phy0_set_vbus_detect(phy0, 1);
-                       mutex_unlock(&phy0->mutex);
-               }

-               /* Enable PHY0 passby for host mode only. */
-               sun4i_usb_phy_passby(phy, !id_det);
+               /*
+                * phy_exit() may have run since the unlock above, and it
+                * holds the same mutex: only touch PHY0 while it is still
+                * initialised.
+                */
+               mutex_lock(&phy0->mutex);
+               if (data->phy0_init) {
+                       /* When leaving host mode force end the session here */
+                       if (force_session_end && id_det == 1) {
+                               sun4i_usb_phy0_set_vbus_detect(phy0, 0);
+                               msleep(1000);
+                               sun4i_usb_phy0_set_vbus_detect(phy0, 1);
+                       }
+
+                       /* Enable PHY0 passby for host mode only. */
+                       sun4i_usb_phy_passby(phy, !id_det);

-               /* Re-route PHY0 if necessary */
-               if (data->cfg->phy0_dual_route)
-                       sun4i_usb_phy0_reroute(data, id_det);
+                       /* Re-route PHY0 if necessary */
+                       if (data->cfg->phy0_dual_route)
+                               sun4i_usb_phy0_reroute(data, id_det);
+               }
+               mutex_unlock(&phy0->mutex);
        }

        if (vbus_notify)

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
--
2.43.0
