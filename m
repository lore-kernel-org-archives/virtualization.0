Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797311398;
	b=KC0WEwLK9nT9tWrKvvl94cs6ajNtQvy0FE+zipBArb891npy4Y03qcbNP+vFqehR302I
	 +0RDybv9faH5s4C9+Nwa1SlIchzDmCn/XwraPNo2dn1AqtsNgxylQ/it3A72WbCallJtT
	 H/hYCNxBzqOfUAF4Oa7FoJgdtPsmd2XMwD9/I0GxhyBEL+G32BmX+s0cOo0CynwggshSd
	 Y4oeBnBdP6ipwxPkt3HJgWfVvbTEusZkrXr01gvGGZx9w2bkwY3s8itlrh+VPzsH2JuU8
	 DmVrza98raGi5ntUOZdxKh7Iw0CTjrst3Gs4VmUPp5IeK8Bra0nVjqG7M3/IvGgV4hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GLKT6F6mBc44xHGRuWHKilhd8q8fBrGoVswMP/i0mgU=;
	b=MdHTqo0ndnaEyEXtLKjMx8pUiZbkbCzUh2c95aOr8QQMs66e74Cz+ZRUAGq0aXvdbtSS
	 SdlxkBWUCme0nvZ/YkWl3MZvcKh1/PdZsAtWRSUetdDIFm2VLo6Y0WYWbglJmcKLmURR2
	 fImlqWm/1/jAc1H6c0n3iOedSpNjP/Ambim00nruRYjbaU8V5Fu0PYeIJ3tAlVT0JPPYE
	 BOhKyaK8HmdfSBbgMyJPwnuLlX25sNReD6CsflbPRpT5uV6cZLcPW8D/VUWYjbrn7KOQ1
	 pK4Nmyd17wbpuzU1HFNPpCeARDZFnYbNbeHd3mXyVrWfUobJWWhR8Ew0b0r66SpV3Lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AK6x7sWt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E270606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 05:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E270606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AK6x7sWt
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so271781e87.1
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 21:09:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797311395; cv=none;
        d=google.com; s=arc-20260327;
        b=YSzNmdZ5/+G+IM4YsT7s7RxO7Bs8uMv+YvJ3LoK53/p72BHRQhGDfNLaCVMt8sGxnr
         wded258rGk1iAc4zqalrrp9CN/DSDRPWpnFy7CjmzQuG6OqhB54utXwAmMoWwSIQV5w7
         bXvz1rHR630h35ZmD+1h0drBceUIYK6/f/v2d1N89bEQffLAhw7VXXsC9NumMf1RVXwv
         c1KEFDLF8IALcYNSbImrDiFaQ0v2b47tUZX+jcf6XSdIYpMcCk5c6ab9Pptos05/Wlaw
         jnXNdFy+OcNVfpFOoHF6DQ2gYWctelAHtKdSufVRzm8FA6KCKcwFet8uqrbR4Jg8haAq
         qByw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GLKT6F6mBc44xHGRuWHKilhd8q8fBrGoVswMP/i0mgU=;
        fh=Uf+Cfae4zUDLj5pGUXsCoLhhkSPjq6NEH0yQB0u/+nM=;
        b=OWJ/BzcrfyUDJDENa42y3sxkGP7+ZEf2/A3XFxhb6Jm42nZ4cHFfFYk8w+wDovFRh9
         MgVUA5VYq0NsJjlDImvaxpJ6kvzylDULvlw3mjU5Z1y6YgoXVoLIqiLTZ8x5Fl06vbEk
         jfgKNw3FgaYhGRezXfp3clK3wYLREUYAl0VKH0z/C1CvMjOdq9uNXvKi6oVL7bm5Uv4z
         mI/Fw8nzaN5M1rzMui9LMAiHm1KuhoZX3kcQuhbh6iR9kPirhHQeq34NsK0Cv7F0W8Dq
         ox7FICu7TsBjY+MdjChpTokPzhow588jNZly/4ThbwwdYNtT7ttIkpbRE2+/QNpRFCTx
         Ys5w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797311395; x=1797916195; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GLKT6F6mBc44xHGRuWHKilhd8q8fBrGoVswMP/i0mgU=;
        b=AK6x7sWtMQmMjVPnnXLxAqqv+xp65dZwgXN2GZwruIt9CJE3nzLD4yFQjQtQPqVv/G
         Yf2BlvBgQc177nVSRHmu0t8I3i1GJU9O7VWWIXuCraFNNH9SqRhBbvbRkYvY11TFhZhh
         8bzMaRQcPsnQT9fOROUha75uXTTzUPW2xbomGOTnD7OEHhxhnRnCJ25v5e58e/jZXiB9
         VzeWnb4FqAOmiLISE9vej7ns5ATgNXFe8N6M+7qWcQwD4UN9B7tfLDWcS4lSBMPnT6vp
         y2VEJiRW7kGkILZtuzHXWLyxsGqB2hhXkZEzCQ4jSPDraYNGQNA8eqCaH2hBOZ7W19za
         6tJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311395; x=1797916195;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GLKT6F6mBc44xHGRuWHKilhd8q8fBrGoVswMP/i0mgU=;
        b=FliK02+7yJAqnguh5zgVprWA2K3CdzX1/KFpruQrg6dSY6uXnpzR+PtFRaO/D4Y7+g
         R0F8+PkpEejDgWNPKXs800+v5K8WVHVMktGWWIfs4wRQesTQcwWGrYy37l01pyBTtA2k
         O2DUl4njY5SC/z2KgTYxnWZjWU8ETV24tCmUzW19SijuXXdr52qonYn1S3XZ1yv/lEFi
         8YBCebzOtH9WP5uHMByFm5TaRlYhLg3uCSgQyRRTl51uG2f2N0BDnv6x6qlcl0TGv3Xf
         6jjuSO5m+X73m5I+EaNvoZp/QyvdEbiM9vAAVDIwi0ocaJQbua02oWDo5AN/8DYBdG/z
         YXWg==
X-Forwarded-Encrypted: i=1; AL+hErEYfojrVQlnxWU5sLfQSR2KQsASO4ccKgAd4F9hVnqesgxSYN5fm1EhedwM++V6P33Xd6sz9Ayh93Ze6z8kdQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH1PVhEv3Lv4UAQg+XVycQ+1SOMY3PV/r9e1mziKat0WYtZBUX1
	/JwgnwYBa0g0XaJaKG5Wb9xR4GDO9ipsbHHb3CtTrgg5DjzRdvaDkfXh+PSuPCfZnO6jXplzfSh
	jxGQI0N8LozooLHt3b6r/peUh/wAaSuKjmVgXZkXTwQ==
X-Gm-Gg: AZFdTZfCKXyQP6N7J9YvBTqIZ0MTMg5pbn8MlLP+64HcICLj0xd0NzThlbkgtTQDm7W
	XJppWbgbFscjcSUWyGyOC5dskI+Hoyc3G9CW7ThMAAngdKKKunR65Oy/Px30qmZIwx7yS7AugGh
	zE4hp9JIqAWLK82ozf+idoWLjL7VZR7rWb2u+Oy1GS+vgW5KB7FJZNuOleyKrEaWA6K4FPDDsfC
	Nn1OUrrl0FZdqrOwqfHhPju0GbIaxsY7lsQTLnOjVdr7drzYGoWN0nX7KrwfxJ9Uh/FFSAU/y/a
	hm89dFaH8ohlZ35jxVFGqcNtvqPz+HUN6ftSO+R1EJnVOEFnfVaOZEhppLTJz/hh6A2YkgeUQTg
	cPeP4GUUX88gJ00H0J7rl3tdRZrS2Y7fJkRN3
X-Received: by 2002:a05:6512:33d2:b0:5bf:d063:619 with SMTP id
 2adb3069b0e04-5c518921ed8mr2341488e87.28.1797311394888; Mon, 14 Dec 2026
 21:09:54 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260922050251.403857-1-oss.patchbox@gmail.com>
 <20260922011619-mutt-send-email-mst@kernel.org> <arWHzKEfy6HKMZr1@zenone.zhora.eu>
In-Reply-To: <arWHzKEfy6HKMZr1@zenone.zhora.eu>
From: Viresh Kumar <viresh.kumar@linaro.org>
Date: Tue, 15 Dec 2026 10:39:42 +0530
X-Gm-Features: Aa3M54phaWMKXnWs8LUH32S_vQ6hl5sr_TWVZkpSAa73slLDb24LAq-RIDj9PGM
Message-ID: <CAKohponsF=v6SpMP_kRvr5ZtAjra7mgWpsPNSV6adUud=v8N2A@mail.gmail.com>
Subject: Re: [PATCH v1] Revert "i2c: virtio: Avoid hang by using interruptible
 completion wait"
To: Andi Shyti <andi.shyti@kernel.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Yuho Choi <oss.patchbox@gmail.com>, 
	"Chen, Jian Jun" <jian.jun.chen@intel.com>, Vincent Whitchurch <vincent.whitchurch@axis.com>, 
	linux-i2c@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 25 Sept 2026 at 01:58, Andi Shyti <andi.shyti@kernel.org> wrote:
>
> Viresh, can I have a comment from you here, please?

Lets merge this first. I was hoping to get a better solution but
that's fine for now.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
