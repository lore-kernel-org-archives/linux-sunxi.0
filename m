Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345060;
	b=IDab3zh1ptyZ18uSMmDDBhRHWto4tQsT4b27v37ZNiRw56OMscPYcr7vCmFJV76PJTic
	 8stBtWOhNt55dOvd++HKjhti4maN9Fe+xd+DARjLOLtpRQqb8PE8pAKvqIiEObzpzsfFU
	 Sf4vn4Q4FDHtg4f6rd2MVHTN/MAjcXlBXoywAR+u1wjS3cN+RrUZEPGTTNwkn4gC6P0Pv
	 iaO7MS19bTnrFX5BGTFQSKqfuPLoZdf4rWSvEqLUG+16HLGsgHJh56f9i1sgRKEKyo6AQ
	 y7zVncaoCiNy5K8/TFEyTKf5jjslx5gIdsTjoinUgiMbjP271mEcfCrFvX37hYibNNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ysIryp+uLrmpOK3QiyL8pmwMxKUW8VZIXmZSLKIjciI=;
	b=cyCSACxfFza0YZUsYXiWkiI8xFMeb7bP0nL4+WTXUUMMZouISmVMhBl7ObTmyaA24e2a
	 RZy4jW1CQypWS3lkxij0sXNgCscRkeySXfbczoQJqKsQh6d58Hy4aeOc4VqonPf4TnQnX
	 PEtsKvEe8ZZLWs9u7wSRL/Ll6vdOz6YUbhadI9oTYN4OvYYuVG0QfJ36LRVupNAjvC/e2
	 LzTDkZ53kz/8sGLNkJU04j1EML3WQ1n7QCBQ9L1lqimkicpqTlyQH1oHCsqIcJkrzGJ9W
	 f/i4rdqeHrtQPyOjvCnRr+HnKWP8oZjFB1QA1NmjmfFz0DfKyo1keQpDIW5RZrV4k8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9d+VOni;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8F1606A31F
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 14:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9d+VOni
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-6798eb0d190so670951d50.3
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 06:30:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797345059; cv=none;
        d=google.com; s=arc-20260327;
        b=kT3By3ZF1rqlQxPDoxC8OUowBDCyDmMBAL+GmzIwM5CvXc6DV8hR+dz6iU+di5LFSG
         ajxqz7Wes7SPL47o5KiTXViL7haIYESXk+BPZQHNPCCVilQByeoj7HsaofL6To6cw9bS
         bpUMbY9qCEJ+SC765k4rWO4BwZh1IA1hJ9k5ZifAFSUdJoa8+w+D7044FdjqmVJk1BuX
         yOZwAfl3ccNzmL0a+J8ywdRimnyAz8HiKv0hJZr3+z6ep+G48xRATMIfiHj/f3YCJ3dk
         KllhL5rEflvo2loxqLgHusgY3w5RAyb1mygfLJWOysWXSF0lEdwlan9TIz/ZheYDKGUL
         fyHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ysIryp+uLrmpOK3QiyL8pmwMxKUW8VZIXmZSLKIjciI=;
        fh=1AxocGypxqWxWePpyWLCzLkkNlfcUPCqbLqA/eWVENs=;
        b=T9kEWBPYwqwOCc06OYsYyeCRiLs5HAJSf/MNM1pG/8HlO/R9oONxsFnN9f/l+Sqg8g
         Aj9/VFKBsHkyzDtPHj7bIL4cSX4Ql/QuLGvPxM1jYGQRaedPBMjonfD8Ymvx5JU5gN/l
         XWnpifNHhVkCR06p7X90aoirlFy3lgY7sF0iaBlmKCKIn+NTHU0OHtd2Lk60Q6yufahF
         cdx5XUaSF3q5vD9PJ0InwD1fFbvAx+CWE8PSiZl1PJsBiq2IJM8NKSobT9S8pNGjODI+
         IowOTuWvNkiKSPpXuSvSloCKOwN3OQTfxhSHqEws31LUl5LOtwXxO14DXpL0Ee6QWp0S
         D7Cw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797345059; x=1797949859; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ysIryp+uLrmpOK3QiyL8pmwMxKUW8VZIXmZSLKIjciI=;
        b=U9d+VOni2ZtA4Ha4X82WNdeJ9YN4LkKq2dCrBQv4tGoHWsQ4VSWyDgLVHjvEB9wMWZ
         wTVx5WlBnNHmHQ5PXA4b4FjCej3eADA8ZHUztp916NJquoyfVeZQpmKdic+P1zlS8e5+
         sUR+tSZScIRu1+VmCKOws3kVd8Yk2ey0acQYII8jVKPrLZSoSkjlNDULKFeyCq3i4N5v
         nOyCQWem4Mj3rou95wt+aKoRggDTooLoVu4UZDWDAO7JAVPRLjdo8KdEvFxRUQpGKZiL
         TTBHVajfQqekcjsURuUaXn+WCSu0NXlmtwARUAifdftM1QppHVxCXc3vmjQ7CndaHIsO
         axRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345059; x=1797949859;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ysIryp+uLrmpOK3QiyL8pmwMxKUW8VZIXmZSLKIjciI=;
        b=1Y/sgdL7yzG+/zW9jIXlbD4oFq+nTeT04LEcc3Wo92d9mccULMLTGf1gUNmVVgqkkl
         MFiqsxsaEMQ+gSHdtqlqHJY/T8IfZc7HLWMiblJ7u+fxNMC0pAFP6N9ogI4+PaCyIdlj
         UfP/SFYOMOY5d75F1BTAh+wOp3VMik/5AKrVQwzSln1enBhVas0Xw/IBXnSfHfLZkRCn
         RbKGsyimdJGqBqU4sQSJACG2+3sWA/AoNcgh7si8xPvtlb1mO6c+zSSKkbBsBNIymAGI
         9+ozmIGCDF/Aen58H54x2Ljkct4YIK38iJ/bysyakuD2yOAEG9nm8HwKHtutRMMT/7kU
         rd1g==
X-Forwarded-Encrypted: i=1; AL+hErG93jBBoWFWkRfbkK5+ksslI83ypSUqWfn2Zl3fapPu95nGSxoI0bAiJG4SI/ZdiEi8lIookMgka+t/7g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFDmg/eHmpG314CnAcaQYo22sgoGt7TDdHHn5PZK1OpAJkALoEv
	LTViwzNHM24UWsffjLeNX7/dmrKxmUA8lW3tJBh8lYAT8onlvjy37dcyZPV27afhyk1ACEVZOjC
	VtiFoZjoqZHucAcnTjTm2r+TUkSQQxRZ7bKUg4g==
X-Gm-Gg: AZFdTZcE+mwS95ZOg7ZfQGN6rMkXIu8n1ytx3ZfDFfByIDD0QeFyxYrIwsXa0wZZAGQ
	bdbTE5QN3nBQnkJT3akkxCKywJkYE+kgH1Yd6L/uy4Z+ZclF0qjMLXJLK6ZfNQyi9aQXhUAM/ta
	35s60tu8ST0sMXlGw/DoF4S/6q9x66rJ6g3HBQiuvUsYLCAPec0ZvxryamroTuCEO96m8cFp0y7
	S9E4JYbfzKDyk/oLJUaTW/Mh4fMSjXlyKtRfJ1/2U6AJ+YVx5I8ho6ZgmHwRI16FRlvhjSUsytp
	MyGAoZ8kh+vs2JiBfZX3O11uZswsGcXfSTzLqI4EhVkrGL7E9FeargW7Nu1VskqDboMn9sVg+pa
	px9x0FpHQZ5i892sEIp/HStLc0GQgRZHjqMFqSdasUwH2oNP2yWsUGrBj8PNQaRMpUkOkUbv6A4
	LxjyriQiKlwUkxI0e6KjcucFAP3WYxYuWh5pJ7
X-Received: by 2002:a05:690e:4785:20b0:67d:a4e2:eccd with SMTP id
 956f58d0204a3-68067e47beemr2716333d50.101.1797345058879; Tue, 15 Dec 2026
 06:30:58 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
 <20261215-musb-sunxi-unbind-v3-3-b3c338e97f5f@gmail.com> <sashiko-outbox-270115@kernel.org>
In-Reply-To: <sashiko-outbox-270115@kernel.org>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Tue, 15 Dec 2026 08:30:47 -0600
X-Gm-Features: Aa3M54oG5-tmSfxidTGByEXqVc9pGCwc3lMTDoyZZvDykak-vfaG4LRwvYDC8Qk
Message-ID: <CANxy8yRuC+B9ZxQ_H0RQYUGDAsudnEiZRAAtOt3JL0-jYrRs0w@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] usb: musb: sunxi: Unregister the extcon notifier
 in sunxi_musb_exit()
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Content-Type: text/plain; charset="UTF-8"

> Can rebinding musb-hdrc leave glue->flags stale and out of sync with
> EXTCON_USB_HOST?

Yes. glue->flags have not been reset on child unbind since the driver
was added (744543c599c4), and a rebind gets no fresh cable state. In
current kernels this cannot be hit, because binding the child again
fails with -EEXIST. Patch 3 makes the rebind work, so it can be hit if
the cable changes while the child is unbound.

This series fixes the crash, the failed rebind and the PHY power count
(patch 2). I would like to keep it small for stable and send the state
sync as a separate patch: clear the per-bind flags in exit() and on the
init error path, and read the host state with extcon_get_state() after
registering the notifier.

Tested on the K5C with v7.4-rc7: child rebind in host mode, OTG with
Gadget Zero, and a test DT that shares PHY 0 with EHCI0/OHCI0. Not
tested: a cable change while the child is unbound (the K5C has no ID
pin), or a real board that shares PHY 0.


Thanks,
Rajan Y.
