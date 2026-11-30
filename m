Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796049322;
	b=P7znMb86Ji9JQOWrgz9s6oTMxj7FZRIbx7sAP9cHpSi2zzfbepiD84lJSjA0cat1Ba8j
	 2Uy+JWv2V1dhzdh503CWETxbivSXHuz+tzWxEckwOa6l8wFj3rOCg7IEfO6OSIx5QRO5p
	 B+CPHfdnRFFZhcusV0g54L2fgNFq/+E2N3AOQyEMCGYtqzilDA8sL8OfcyfubLrW1yLUR
	 CBjwQAclepy28OLaXv5ZTnQ2OuRzXKiC0ZpitCz/dEOtng2yZ5zaIreFf5tlwRxE4ttir
	 x9E0dJOQ/oarg089i7t8EuYewmIqDyDDpKUcg259UuR+LKneUA1kRfzzvg7AJfGtsMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4xCkI1kQuRgP9cmRwv4xSn9RtZ1jY1llNc0mIUAQxdk=;
	b=G6VmNQd4oh7DeExsWZllWW/ZuVxy1hOvU45Wi1CnLze0U3gdmZd584xGOasfY9N8zR9U
	 j6h00VfTLMo/ng6dCqCvOFxXQ1XtiXXKDkVkphNdo3ZoYd7aJ2vfedKjLm1XBqG760FMj
	 O0vJA/pPQ+drCZrXEgP9TH+SxAWGzgnDIaqOnwRRK2B///M1ztoeEWDnA/FQ94QYLuVQY
	 2vF7HwepTJFCcEoIBSc/21yhktP61do3th9eVzZB38JHqcom3dsvEWm30qkW0pehbWljz
	 KETb6kRQSFQvZZ1Bztk7dzfDeDaIZhpRM+CPtZEvuPJ0KIImn5wDEHiBdW8/z4F/+JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=n8zENAQU;
	arc=fail smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD88E606A31C
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 14:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD88E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=n8zENAQU
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b315dd057bso63552367b3.1
        for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 06:35:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796049319; cv=none;
        d=google.com; s=arc-20260327;
        b=nX4kAp8EHqKa8eBUe8MTQnyk8eSZVcbDDk2kKjWWyugMyj+3gLkbYcGWRKUirAQaKD
         4OEv7h78GJ8kaG3ldmUSnI9QKYbTT8gtknJk9K0bYKtWDV0qpEZC0fH0KXG76o091iR4
         x50GF+97odrfC0ItB5IBqsROUKNb8/awN98lC04ER8Oes7VBlifhMk0kzilbZMf47J12
         OK+CvppqbPW2dHpm85Ob8v0YIH361H12w1I21BwHFzU6c0mwUppIoAB/G/HqiXe0QhF8
         eZ3vrfmJvQ30LoCl+u5ifcBuXXPHwHk/xJTXDi6tUZgnT1VDBe4KvmEDsBJgYXX7rSnI
         jmWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4xCkI1kQuRgP9cmRwv4xSn9RtZ1jY1llNc0mIUAQxdk=;
        fh=HB3IME9hkCJJD+7S8PoZzyb1l30c2QoQOWhhFbYT5bY=;
        b=KE3SAmVx/qtNaLVlpwcHu5FALcGt0/4ZWHqAuHNn6FkcoXy9GTQ0pa4P+S6yxlVQaU
         RJd6v1Tm753CHIfVZWKxhqC6jKr6dprCvE6+STaFeHq7tnmVtUHUWmFMY0iG20SMo/zF
         Er57HzG+Kc4Oe3ObYxuv+jSoAXasGeUM/BJkY2f/GvA5ennL7Xiw3dKUrwlE+6PJXV1V
         xC5GweO823LskgrNf7wdWyOlBWGiwLZ+eXcQeBcakABElsyvCGU9EXP5MmzMiEMlggNv
         7xOGqtTEbXVv2++VjA0qINcGjdXKqZsZkRQcFF9ZGAg9zu+JJ0nihTzeNcs8XdDRmFuz
         Mxnw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796049319; x=1796654119; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xCkI1kQuRgP9cmRwv4xSn9RtZ1jY1llNc0mIUAQxdk=;
        b=n8zENAQU4fD9bYBllOUVixOMZ+EIsnaTuSqcj/6kkmkxq5DTp16PBUnFP5SIq5659y
         GhLJHq5Js7rZxgR7HoxKAgci8xGAOHj1QnC1rmyMRiYHp2P6k32m5epEFFCga9YWZUOi
         11MYNfY1RpeFEHO4qT2+FgYvmqOu7v0m1Hc3k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049319; x=1796654119;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4xCkI1kQuRgP9cmRwv4xSn9RtZ1jY1llNc0mIUAQxdk=;
        b=gsy04+/ySVbHQ9my9QKBWFgn2dLAvKmHw1EirgcUOoNIQ4BczNrtC7uFIb48vVwo84
         3N8G3niNj9Kd3JhQO6F4tHgRZOC5fqKlSlhBZ2xyK0nbbXGcAoymWTM2njexiLlM1QwM
         HfcuB8ipqEBQcrQcSBdGmagoFBUmUmnfv6WT8xhQrpWoTYqqUsLXqdtEH6Vx6stnUzzY
         3kz/R5dFq4LgP65N2JbHKEe4OYIsnKp8TnRWUXHOjTefLLWthoDBThxO+Px9kDvqhH6L
         WPwKfDlMgXbpHE9sLJD56DyGYhdGMKWyYZ4Hvs8h+SsrZ2eebFEXmlAoKkiRgb4yMyD7
         DJkg==
X-Forwarded-Encrypted: i=1; AL+hErH6z6UquALx3iGBe0iVV3uznVRhDvMpeMz+Uwrc+SqYVkUfYJTnyfE7DwEFVi+Pe1aFY5dYn/0ZikYWDv9+mg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/yEkSvH+r6GF4QW0LHerFIbURQ4Zpk0rLKrEBhrdy0G8aSZpdQ
	eqIdnLXThLjctN79gm6wQiA9/BjOIE8Ql8grYWzXfb7bmLPZh5VJjBdtiE9XrRIj917TWOdl2bF
	Q32q7JZjVLWzG/a+0tAMx/BFM+uIeMQJ1KTNh03Yxzw==
X-Gm-Gg: AZFdTZfq8DA2WeQSJXKCD7AS05pCBkO2qGoUzdGTWLjartQrMDxDEBngj2DQ5EVfKug
	LW/eNbM65Jj0RfoQ0IXMoBKFKNsQo6ANwI8nsNNJu10kFSEmsWEbrdHWsVmBc2xlI7+NUS21von
	imTMg9FML2jBJhfeSobiobtD9+beC7M1TJUvxmJaUb9cIwfUrWeWXJNKRL5D1GFxV2s+04DREU6
	bnXFsMoMvY3aw3NF8P0CZgG8h7YeJf9VxJvIUNCGycLCeOAe0/PYNOSp+Ae6qkJmE5enxiTCDd4
	iDL7i6IfDMiQ5G5jfdaya5XutSpHOUsltOTEwFwua0HpuSqhpM2xTdhbXapt4kOXB5Cs2Ozq5q3
	44vVK2U5NANSBLNaQuaBZZy0pCp8ytfvxlKhFnU5Wgczvkgm52AhOjIdJrolt30C+VBvVaIYFhS
	9Hhlg2O6GxgVfqz70=
X-Received: by 2002:a05:690e:b87:b0:677:c6f6:8cac with SMTP id
 956f58d0204a3-67df40cf6e5mr13197791d50.0.1796049319416; Mon, 30 Nov 2026
 06:35:19 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261126144719.232329-1-mszeredi@redhat.com> <20261126144719.232329-4-mszeredi@redhat.com>
 <6a3d5a9d-9b38-4f6f-be4d-43515c72f8ac@kylinos.cn>
In-Reply-To: <6a3d5a9d-9b38-4f6f-be4d-43515c72f8ac@kylinos.cn>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Mon, 30 Nov 2026 15:35:08 +0100
X-Gm-Features: Aa3M54oXmvncvQB8g96Y6uNw21AZe_fnc8ODQtvtsbxtppB8bn1x0XQSpQpE1l4
Message-ID: <CAJfpegu8XnV8DjLqzEKDk=cOew-AG-6XLPJMfgZX51Yv4qp8gA@mail.gmail.com>
Subject: Re: [PATCH 4/5] virtiofs: abort the connection if the server fails to
 unmap a DAX range
To: Li Wang <liwang@kylinos.cn>
Cc: Miklos Szeredi <mszeredi@redhat.com>, fuse-devel@lists.linux.dev, 
	virtualization@lists.linux.dev, German Maglione <gmaglione@redhat.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>
Content-Type: text/plain; charset="UTF-8"

On Sat, 28 Nov 2026 at 04:57, Li Wang <liwang@kylinos.cn> wrote:

> Therefore, even if FUSE_REMOVEMAPPING is skipped or fails and a subsequent FUSE_SETUPMAPPING
> is issued for the same DAX window, the guest page tables of the old inode no longer
> point to it. When mapping that same DAX window to another inode via FUSE_SETUPMAPPING,
> the legacy implementation (the C version of virtiofsd and the out-of-tree DAX patches in QEMU)
> directly mmaps the new inode over the same virtual address range backing the DAX window,
> and guest virtiofs only inserts the DAX window into the new inode's interval tree after
> FUSE_SETUPMAPPING succeeds. Thus, stale data from the old file will not leak into the new file.
> As for the latest Rust virtiofsd implementation, it simply returns -ENOSYS for any
> FUSE_SETUPMAPPING / FUSE_REMOVEMAPPING requests from guest virtiofs.
>
> Given this, I feel FUSE_REMOVEMAPPING can just be best-effort, without needing to abort
> the connection.

Good point, dropped.

Thanks for the review.

Miklos
