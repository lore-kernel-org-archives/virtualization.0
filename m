Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864706;
	b=4eOMZ6jrOF7KpBaCrE5xNuSl3BT326OSMUK0bGsE5dVoHbBN1o2x3YzY7kkI3+qmNNhL
	 3Z6dOp7dd7/KNtdiqMWk2Nj7nFpEB05XbY/YwyR0r9ud8i1ObMw5bHVi1aruw6EOF6b3u
	 fx5kv2Dnud/nRxMJD6KZTUoljLaZg6B1MfsMAnXpqUtMlEfh+1Hq1hO5n4UajJQpvApnZ
	 7Bi7KsRFAmMYy698Tt+RlxseEVxwKMANSfFVm4lKIiw8NsN13g7gEhKUD09Tp4eIVRYG6
	 SQRi68YhRxZAINS6dh/l21IXlYKEmuBZY1elVPeiuYIk1t6RJmODM2O4cZwG6i0nM+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=S4VZoXdZ4Ta978mhZAmtDUjsyygCAyM2TkLuJp6l2Rg=;
	b=dEzOZRx9EjvcgYEkUFQIKjNF27k377NN4tO3Hmpwaj7APdW3QHiFTVaZIj0+PduGdNMm
	 N7Ifhyu1hTF47wH+to4JCfGNKO9Sp3nwVnnKY+v6c8W/MDmAjtbWKolTNMiusNgcul60f
	 z177REoLDAC6UcDunxU38Q89o7LCpp5By0xtOAlHSslcTuyaS6PB339/jb7uKPPv4a1P1
	 N5xGLaclEc42p65ED/B0Ohijo9hUZOZRzRta8s7QLzc5pd6g1mhGiaUJDY5TWfWqsm56c
	 uoEggYGnk5V9s4WOtCoMzedPI2LOtW1XuME3nSr63fkvOEURkb3ma5At/sMrrPHLjoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAVmbIpc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E5D606A31F
	for <virtualization@lists.linux.dev>; Sat,  2 Jan 2027 04:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E5D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAVmbIpc
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c649bfee7so682191385a.0
        for <virtualization@lists.linux.dev>; Fri, 01 Jan 2027 20:38:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798864704; cv=none;
        d=google.com; s=arc-20260327;
        b=PeNx9HwYCGgQMhc3LmrsWwUVADlD2inRpFG21lAAu6D5QiLr/4DFTRCFBcpbhb38UH
         rIdO0uRPWYtzGkiZ+t6PiYCUYwX55gwzZrFweplNcR35AYqvXjC44sappjEXdvzi9C3i
         JsUlJaowauziznQL2gr1UwTcfMu1Tgj91g4YEyuGgxV9ZSIOwlNZu428Js3ci7AHBoUX
         xvAb+uGegTHb1hjfpDlWOYASaEN3tD270yzNBGtiv6kRoZY4QhkMpn1WxVz9sMVsRgpv
         msvaWVA3z4B1ZQiT2fMr8tI7RtE5pCLk5QwkOvQBMREDa2/TMZ/x2k5keKkhmkHkoE2r
         FBEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=S4VZoXdZ4Ta978mhZAmtDUjsyygCAyM2TkLuJp6l2Rg=;
        fh=DLBBnh36TMHu9uiZsxdeD0pU4aJhS4jfwJHBWzsTz8g=;
        b=sA63riqTRGPkEA9CaSIwKTQImhZGEIoaQRznQZvwGUuMig02pByrLvJ1vuiet7c8/k
         Pd6vlLJrUF1GenVlBawvBZuEHQ367L4mgDGIv2fb9pN56RxLd0DqCCTqKNGLSLweY2vF
         8RG/nlH3uzsVdW2zmbuDKRWSVSxyyIgRXGfqpLXu11wxbIWSy11I7f8h5KQuaJe+NYsL
         e1tB0DsspofdaQ1BGVicpXvChPDrbFmhXtJ7wMbBegrKqlWtVXSIZeA0wwjT5cxhx5sW
         PvaKvhGd835dI1gCqAIMqKWjmxiWrRxY2AFtZvkwTYvjWbAACWwJkYHYVz9mckp7d764
         c+Nw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798864704; x=1799469504; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S4VZoXdZ4Ta978mhZAmtDUjsyygCAyM2TkLuJp6l2Rg=;
        b=xAVmbIpc1cBhBoFszBo47tP68vnW5x/GtlSNkfMxtKE7D100XukEr6vn1Zl86yMVeD
         1YUQxK9SEaq30goWwzkUum8EKzjNcGbsoTSUAjqm/1nD0pyXXtnum0XOYDKQPJdC2Fk4
         rRhm/el//yKWnbCm+WHmj3e0bX1/3tpvg+P0W3MOFuiIoTkQezdFt11xnpr5ByIIF2rK
         QNQ+Q/ztK2beOoFgSGrgeAdO4jkZtzPLhDMWlpRVv130mvt8MfWYKVfhi3Eil2qcNX7N
         w667rHGWKFNKsdSoBOHwlx1QbiHv/xt/yLSePF7TDvNyfQuqvq6S9Jlg8scTBSJCGf7D
         9MjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798864704; x=1799469504;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S4VZoXdZ4Ta978mhZAmtDUjsyygCAyM2TkLuJp6l2Rg=;
        b=1ypNXL7h2k0hugunyuZXOECfn4xvC1D2XIc5ys/URHbGa1cqpeFNHiX0JMtBVnc/nl
         1Z+osvay/zVkgBevn/c2VL8LwbZqdF2+j5LmmN94GJGMQ4sjWle9dcksUWtltlzKug52
         9LJzKQoNCO7t4Fc8sp/2g79nb72LF4IZnM/Bgz3FlnA+NezeIaWDISCMxGgRc3cTDb0X
         Iu63Yxi+ulqlqWIAvXGspnQko1FhAqmYoUEPFaq3va/yXMIgkboT/IDggZEZkAd6DvTs
         gnJYRdlylBSQTFR9VTJITfcEBbb1JVfS3mnI09xFr9VUUR3vz+BG2aot1q/PIUQaRSuz
         F2Ng==
X-Forwarded-Encrypted: i=1; AL+hErG/B/BRBZCSAj1MOI4p+7Tj3zPbRA62V1xkp/EP9xB/7dhDQ4M2/fCthJ1fOgoBjpEp+bb1GdW/WUAvlm03Cw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGvzaQLiyHzYJKpp0r909mWp4eW47kOvtCK8TissJGnp/f1u0M+
	oSvSWFgU1lGD5saDLGWqWZVTObbd/5vGzd4Q2zXvQm0Ja9E0mBSiX9kLSpWqDZniZtw9yGYTPyI
	44Ng+v8FIcu97He0eeEoRJFQWSFkotVk=
X-Gm-Gg: AZFdTZepHHUeuMB6Elj9WX49wJxf5Z/Viq5cMmy2KpXPnhVTFr+SDeInUtGoMFnUhZT
	MnUUesn71JPx/HR/z341tTWLbRgj5w3vLwlePLCdYhYFfTR6hgUtV10DTxRwqT+fortxZN01EMH
	8oYzPgJTt46wwBvWU9A5BkeU5BXxKbeK3umS0ru32mHYBKjMAnfsfuaEkclujCqyn2XCJzTqebd
	OgfZby1tHZ+dWSgm73kOTO3k+ZSE4v+ZvcAFpRYwFLNgIzm/gJF9pAomsiWy0XNoPHNWihW7Hsf
	BO1XhXxxjy/9SeAX89izJo3BDVxMOklGMCSqWqPnYbYcXv+3xkoW7OHQVj7YEZMFSEVCpGNVzcg
	jyN3o19OVWt5n1smfH1RCU1AOH8TdvKHCGLqmwi5xcVMYSC6fwLeOYOdErw==
X-Received: by 2002:a05:620a:a8cb:20b0:953:3dab:e00e with SMTP id
 af79cd13be357-9562d842adamr4224112985a.31.1798864704148; Fri, 01 Jan 2027
 20:38:24 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20270101134009.45637-1-physicalmtea@gmail.com> <010001a2d44ff7c4-1539f6b1-1131-4d53-bd24-2f6d0b4d3956-000000@email.amazonses.com>
In-Reply-To: <010001a2d44ff7c4-1539f6b1-1131-4d53-bd24-2f6d0b4d3956-000000@email.amazonses.com>
From: Jia Jia <physicalmtea@gmail.com>
Date: Sat, 2 Jan 2027 12:37:48 +0800
X-Gm-Features: Aa3M54q_b73ynHg3ByNm9_m43s9nfAYrXmlGnxukX2Dv36hMt-GYRzJSyrM1Y4M
Message-ID: <CAJwVaM+9Hsto5xOScQ7WTx2yLXGaQW3aDC1zdLLchm5Amh43qA@mail.gmail.com>
Subject: Re: [PATCH net] vsock/virtio: trim consumed offset bytes in read_skb()
To: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Cc: Stefano Garzarella <sgarzare@osdev.it>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> On Fri, 01 Jan 2027 13:40:09 +0000, Jia Jia wrote:
> > A partial SOCK_STREAM read advances VIRTIO_VSOCK_SKB_CB(skb)->offset
> > without changing skb->data or skb->len. If the socket is then added to
> > a sockmap with an SK_SKB verdict program, a later data packet triggers
> > virtio_transport_read_skb(). It passes the full skb to
> > sk_psock_verdict_recv(), which ignores the vsock offset.
>
> I can confirm this at runtime. I tested on mainline (4282ca8931bb) over
> loopback, with KASAN and lockdep, and with a verdict program that returns
> SK_PASS. The test reads a part of a packet, adds the socket to a sockmap,
> sends 10 more bytes and compares what arrives.
>
> Without the patch, the bytes that were already read arrive again in all
> eight cases with a partial read. For example, with 400 of 1000 bytes
> read, 1010 bytes arrive instead of 610.
>
> With the patch, the data is right in all cases. This includes linear
> packets and MSG_ZEROCOPY packets with page fragments, cut inside of a
> page and at a page boundary.
>
> Tested-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
>
> Thanks,
> Ahmed

Thanks for taking the time to test this, Ahmed.

Jia
