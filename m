Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431325;
	b=h7YDYKmR3WeAmqmY7G1NXVBHWeaiyGBDcdCbnS50OXz8fM/wwO1DVnw0sQvlF6ou9edI
	 rZ92O7/8Usfaf6DayNPBvWFMX90XlsqOSO9Q1U3f2rdPPTqhLWBWnoubCMzsrKtFnU2S1
	 /b1+nRFHlpNjAdVGBOTpzSw05wKwzK+I1Lsz+wXVMJ0MI2etS51MYaKdiXaE5HOt2beqL
	 oYo6VlBBgHkVahvWBv32+FmtHnLEpu0fr3xPFK1V3j4UpnpwayaPJU15jEZvbLI2tzh2t
	 XAn67+8/PrmTiHDxcPCFmn8vZWu0ixk8VtZzMcd8TipkXK0RpXxfhfNd/t2scT4Sd9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=H2XyqJVIdsuUDWhSRDvf0wTSAK/S0CwW7Bdqii96l4Y=;
	b=D+awAt8eAuHe5MedP6KupQD3mq9buadZzgMKBMxSQMmXKyET4+wiD9eCkHV1ZWEGJ/nW
	 D9zf2gKRBvnUOvSTtGu8Te0ywscdfcaMpjEfD3tjyMlkgVET+9SpcbUs82Ch/LpSTaWAH
	 tZVXAMCdOLWaoURzjzc/5oxkdunCEsbynEmZQKVWdZTbw3Sk1OsGtuC3BGgLV1WdM/BKI
	 n08J7+Q9UBPDEtc11qlTu96JAKl288KyXuTJO3K4lWo8S6gefaytoiniH8gx0zgRKA5ZW
	 Y1IC9JHD3gpWN6Yk2PxdatONS5dvgGpscBNe8sgsVfNJ7Z8r7K2SGTu21ZyEhN5itNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CEnzo2k1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96ACE606A322
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 14:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96ACE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CEnzo2k1
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3084268eec.1
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 06:28:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797431325; cv=none;
        d=google.com; s=arc-20260327;
        b=M6tDt5R2higWyhZ2bfbHjEr9WPp1ucwzCcx4PMHFqtWJH7cHf8he762qTU/fxJZGVH
         77IjFinNZ1PtjKpyU67fDCiz+V/zUvfjhuGVKZjlO9jSmWUJlA/GMxwfWyremp/BXoN0
         SbG2vQOr9ZVHD6q7bh9GwagWRNQsua5qCPk5onkl9yjZMTgMDBBMYkQ3QP3CKYcskXsh
         YMHWeNgFsFupjLXVF9T0gQiW0iQo7zZ30K+qMcgSLxkwRTFhE6eSYg1mQ4q4GLdgRgIR
         xKJvvEK5fTRIhgYGX+ZtpF3Hdy3kNB+v8Aqd6viC7skOZNlUlFroXtaIeNh4M46HWMsu
         GVUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=H2XyqJVIdsuUDWhSRDvf0wTSAK/S0CwW7Bdqii96l4Y=;
        fh=rK53aCxCaX3Jluvp6BRCS3tc9T8EyQWptirBfwxvDpc=;
        b=fbLDRV+ylwuWsMFCcdvmG0RZ8D+mP7Bd9zbx3L4ppweo3dAE+YO3KxizVJnIiyUhm3
         xDLHXhzrtGcvEECNqJKvrmbYFtmkD9dRiDPiYTD1eYgcdryg29BI70fISW+2fbU2fC48
         3taoXSEN2C55/fhWEPvTnPg0gJK7agOQ1umye8cSWUP9Xp3NcEsr4v9XExpbz2U57UDE
         ZE6sd37V2/Xsm6B42K+IW0K1oHk4aRcZADM1IIW0Krh/5U4GHrsKlmkB+k3u50QxmplP
         VLbe2v92cxVZLpRhyAjL7gCmX71RekJeJogjzXp54edeYQLJ4b5g6jT3fSz/7iQgeXsb
         8yiQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431325; x=1798036125; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H2XyqJVIdsuUDWhSRDvf0wTSAK/S0CwW7Bdqii96l4Y=;
        b=CEnzo2k126t0G1Q8gU0CZKn8J7GZlqsU1pH8JDPA/MEMjATycCKV/Ty3TJsyScQmnT
         NYd7M6Fhal936WIUmdCSO+BjruyU5KzQv3evPvblV8igzdVFP+qHJ2B8sUHOfXMrzhb9
         ZLTHpZpKRsE234oiVeC3PpDwVgK7Z0fhgjRFJZcYqaFXdNrdJnNBqON4zJkcFhrbHN8o
         NOrMQck6Pn+YPKMtyrhX4y8vI/0JLgwXecFJxGMwNZf+yUBSZ0DSlJbkLIs8Lc2CltBL
         zzZqyPKsM7RohQU1k7tqGaT/LrMTE9uVtVQRAeUK957iPcFq+7i2RWbfapVms4m2jtJ0
         yd/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431325; x=1798036125;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H2XyqJVIdsuUDWhSRDvf0wTSAK/S0CwW7Bdqii96l4Y=;
        b=PrzOs0y5TcK283nbxxNm2Vi9TimsLjZckOh1kRoNd/sJfxLy6cxUDDo6RRsDJ/YS7f
         N8huThXmlY0tnv0nYnxO3zqeVzGNY2XeYAWPTPWNCQVYkrz8jsdYF22Eq4/BzFXd+sRD
         fBrPtppbM8P+7lepUVBvjD+YH3dH7mbWFThh5SBK/ybCBYeORmLrcrMQA1cGU7b6Kjbm
         n7UR6GccDqZHE01BGULfJwzG99zUyouZXZFVeOdg3CGX34cpfiA9fPYvQ3v79vZWWk3C
         h1Ore/mW8Pg8t8FRyt26TszdG+u3Ccg8nF/s8BxXLoP5xyxYVb2wg7FO4pQKnEJ+IESP
         AGFg==
X-Forwarded-Encrypted: i=1; AL+hErFhT8xbYA/FsxQAgePwFRehkjW2Spufs4BzFo1Lce24h71RB2P/FnpWXQR8r+VP9I7sodVcYDQ5yJE6Lkk5qg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG2d4o8vvuHfoUwhDrq/qYpdt/UxL72jXKAye7lPXV/MRfVmF3D
	L41zAKYPeRzgOYTGwi4ubq6ezAUAcxlchDPn6sEFIJYKaYXuczVKJ1VugFnAQ/tPRof1pfUpg0q
	VFdBEGLaH6HVJWkrVthYQ1mi6UFLjxjs=
X-Gm-Gg: AZFdTZeOM12f8m/w6/lnmvyGYWvGJ6KwmFbCRYa3XJU+A9y77lu6oSkur6NUD9mOKVh
	g/uuP6WbAd0Z/KgSKHkS5TyTBjytKd4EOnSemrkBZ1UH9OXz68Fuh6kNTIjN0iW1SKsDV7pVzZo
	Mt4P4St36RNrQbuIAS3KjxjUOJFe/Sc3q7gl6kX4O711Q6eaeC6l6fMUIbmXpcqn8uuG3PWGdSn
	mpuqcQYR5u1Hw2jZOk4fa9DoOPGuuFL7eu8K5wdvL6F1+/GrpV2JoeKWOfGohCX/VixqlaOMiYt
	1YCh8UPgAg3Te3ECrVCWHrJE5nWNGxe04Wx29VW32Gy7vST/E5cMLbWhj0EAUl817KLiVzDz9N4
	u0PN8qDa7Rse+zRTpBDsdktnZc/nASDkL1XLX76OSuGOAiSEYBHO+3wsGFQ==
X-Received: by 2002:a05:7300:2201:b0:38a:4b1b:1b3 with SMTP id
 5a478bee46e88-38a542fb013mr4543872eec.20.1797431324593; Wed, 16 Dec 2026
 06:28:44 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213062917.1520799-2-oss.patchbox@gmail.com> <5e28ef30-c8e9-4e86-be0a-910c7a4179a2@kylinos.cn>
In-Reply-To: <5e28ef30-c8e9-4e86-be0a-910c7a4179a2@kylinos.cn>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Wed, 16 Dec 2026 09:28:33 -0500
X-Gm-Features: Aa3M54qH5NAIwpxXdKIJtKianOcK-bQT7h1TLYBIxgJFgeFRfr0mZ22FUKnSZe4
Message-ID: <CAGG=RgCvT=xNPQKvJ3voWStxpRY8USx2Y0iZB4azRoJYfTguMw@mail.gmail.com>
Subject: Re: [PATCH] virtiofs: flush the done works again after resetting the device
To: Li Wang <liwang@kylinos.cn>
Cc: German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, Miklos Szeredi <miklos@szeredi.hu>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 06:01, Li Wang <liwang@kylinos.cn> wrote:
>
> So I suggest rephrasing this to: between the end of drain and reset,
> the device can still raise interrupts for completed requests and queue
> done_work again.

Thank you for the review. I will send a v2 incorporating your suggestion.
