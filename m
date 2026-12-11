Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965435;
	b=FywPcpwT+85Au69jb7oPa8CsgGsZXwANiUwdPPcp3qT0KIMzEyHfiZzVYiTnlI3tFbeW
	 nTP39lH+Gd5oQPok7lTDHN8h/eabL5A7M5/Sx//7/idruwRMniz2rIwF937r1Zp649KxX
	 RqdKlKwRiBfqUp9qBsuDf+UPIOwPUcvdAbvrbYvr31GN93/Wy6AQVOrKdejBJvUGwWQaK
	 KTXTnigE5sG2aNcBxpGnUEni/f7UQr0OaLwHiBDgb8/TUKk9yqMQB4SgCt+QIxvWV1fJz
	 WWjomO7Jw0ZpJf86xEcH+NSYvV18VS6rHoZKM1+qWyFpSnUf2RJrW7K3Ri9AF429rUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
	b=eFD1fvuT5TCeSPhCDotUo0xqAviUNQ03NoJGevwVhVylh3ZnurpRJIH3W0Ud+/bppS4x
	 VGrsdDlwClSy5k7MqNRd4/NO4+2iRI9FAKLHbwPepsxWsNS+cwYwAfxaBElrxMM2TYVtE
	 QmVYtTz8nnyfBuzKRacM5lNeRGMV3aOZRKgK+dUroxmHiwt4p4KHqD9W5aC31uEa04IRo
	 FWKCWvV/8OMr1j482FtIkNhIS4WVhrq7QzJvrpWXRk0m2LT3a8mlDEoW9/WaJFCG6Go+9
	 RzjwljYo6u2ZQPejPevaLbgapqJ/JQMBUxgol2XM0Tu/w2bZM7jdz8xKlMKKuSTD4PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4v7wH67;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C58606A327
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 05:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76C58606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4v7wH67
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99bf7b97f12so209077241.0
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 21:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796965434; x=1797570234; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
        b=T4v7wH67l9S2XeUb9EmjsVy+JLq/5z5epM56OCuSEN+iurGR7vemT0MqeA+Be1c2t1
         o55aEkfXSjDQJQfR1LLfQIjCx4ZQRBY2AuaQmEGqjf5FHTnYHpj1QMAFCb5m2FzgO1fo
         i6lUVN56zJH8sC+cU2td4oglRdzkptNzbFsFrYgL0Ym+t2jhf3WHpsS2ouuWnIX71Wka
         FvylaqGXucL65pzpHZwQ4NTd0a+HG8ZfZKVkzRuKu4OdWjv10R1jU6UEb7Ly/ARViSZs
         eigXerlKAEfIx+XIoGHPGxPiCu8LVMMMts1TeBIsVdfX2evLh/UVbCackcmPG7e3c/Wz
         uccg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796965434; x=1797570234;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
        b=pf7RYOg3xY9Cg+DcE0/lJZ/oou8ST9hDRMjk9m8KoRRb3OXeMyegN4n5U1rZyqlbCi
         CiNGLrWG0XxgcDkTiWmIuByPvKEW8mQhgdWhGUhqAlZGrth6fvk+xQoc9Q6h2XqXD20O
         mJtmiwyCBsu8lF3Y3Eo8sRvU5A2jNqI+lgUehxq/Z/ctVSx6e+7NzeYtRSyzmMXDrbzV
         JuVTRlf+SvV0ds2bbSSUqHNDXyy7cThn9J+NOWvfJbr1Fzp9Ix8UCDgvt1qVe4uT/pkm
         u+OxC/eTbN0tCf0LuhVFxgPVqPX0IMtu/lep7iXSPp63Y6lGAT+R81T9a5zFKuYd7W4F
         0AIw==
X-Forwarded-Encrypted: i=1; AL+hErEfCd5pdxVxyMtoelYjyD/4TeVtD7whiXjIoGKrPYlF1vCcE7Op8dUcVQkCB+GlmG7JY4G3Lbu9iMnkv5MgZA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGFx3GOuCSlwS3wcTsM4GdbSs6jctLUojbzVq4lpaPkCfJ1lAKl
	W6XS0kxLT7EPv8BgbYL8WHQjCY1xI/FJnhljKgpxlV9gnj6Qt9uTtuPH
X-Gm-Gg: AZFdTZfqYwSs/Mq9D1d8d8xLkQpfDGKVvPSW1FcZqcw9RuZrCSxK8jlzBODSFuQfyNs
	COpBI3SSUry83kZ2K0Um6fY+y3aAWMgHL80J5c0IE91SQKp33ZyrfOF7806DwDR8ImdMGy5Ve41
	ilUHBd4wkFv/j5EriIOwYbdwWMFvHeGivWb9T8dP9jV1H5jyUhXZSSIn1Ah7Jkhhgi9PIStGDWj
	bL/bFLSVAxhJlN2R5p7r0sUFszVyiIovxc5WMS3W70kYW0RnM6QMyhI7QtNDoPOTXmKv9M3k/VL
	tZJ0CZKlu8epYKLn12eBaHYd9esDj8DIvrW5N4TvwueFQJhXGk6jqq65/mXSYPta0k6GKD43BS7
	z7Iu/9/7IRtL+c3XE4T8wMR4QxqPvCwJ6/ebwZzDehudJqZBgQdv71ByTdeg1Jm97xS7dbylk2i
	JuJcHJRb+QzRpsxcOBGPaq5WG5uWXLEm5/mum4FeWGeCxucooxXQBgR+8VSowWYXQFr4Z9vzPVx
	onp4171ihQCj5FXfCPFBjOaSaOcCXJ1YaprtOJkCvZdnCCu3bCUW8LKE1HKQeoVjG3ITlgHXoyF
	CcKSykBMYZTPtTg4NJVxbQQphLBNumWdToOp2+YRuIYYWMbGmrZp1eQnenIOmZyq+S0lcSqMCps
	bIKMuB1NpZ5mpSr6QR87OwNfC6nB3KzY/Pg==
X-Received: by 2002:a05:6123:4203:20b0:5f0:34b0:a7b7 with SMTP id 71dfb90a1353d-5f069e7fd5cmr276225e0c.1.1796965434245;
        Thu, 10 Dec 2026 21:03:54 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f06aa638bcsm231323e0c.12.2026.12.10.21.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:03:53 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 21:03:52 -0800
Message-Id: <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stefan Hajnoczi" <stefanha@redhat.com>, "Stjepan Poljak"
 <stjepan.poljak@gmail.com>
Cc: "Stefano Garzarella" <sgarzare@redhat.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>, "Bobby Eshleman" <bobbyeshleman@meta.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, "Joel Fernandes"
 <joelagnelf@nvidia.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>,
 <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <virtualization@lists.linux.dev>, <kvm@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the
 guest
In-Reply-To: <20261210213738.GC401640@shajnocz.csb>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb>
Content-Transfer-Encoding: 8bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 01:37 PM Stefan Hajnoczi <stefanha@redhat.com> wrote:
>> Why not an agent, then? It needs no kernel change, but needs a working
>> guest userspace, starts only after init, can be killed, and copies
>> every event out. Nor is the guest's userspace always the host's to
>> change, as Joel Fernandes noted for Android guests [6]. Here the guest
>> kernel cooperates once, by building the loader in.
>
> Someone who can use this feature has a great deal of knowledge and
> control over the guest. I think this should be done in guest userspace.

Agree. We're not going to expose kern_sys_bpf() to the host.

No need for map_get_pages either.
Andrea is working on sharing arena pages between host and guest:
https://lore.kernel.org/bpf/20261205100518.687948-1-arighi@nvidia.com/
With that the prog can write events into pages that the VMM maps.
The agent only loads the prog. It doesn't have to copy events.
