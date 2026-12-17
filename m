Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503679;
	b=B1V9I1TJV6SzcuiV9nswjm2zp+p9E0AFRlc+BQJo4RAh4S4MaiiX9fK8Sft+Dy1cotPH
	 mk5I2OQGg6e4TvUO/6qI7t8yiOVX9Qwxj1yunXocIA4KDk0D8YdeYvVrWUSnpo9JlOikf
	 LcItQ/1zeAACunkdF+KpQNEGCboMXi6dvX8PHYaLj/23OoFq6+NOI3RAOLvAIAYQ7Z8HB
	 +u/V/TPyqBtFJFD5XR17hfUuqSBwNFg8Y4J1kyOHHNfsxpJ/XTjkXHQ/ufy5lx+MA7vZg
	 O5+ytZ0C7L/ABjIjOnQP1829uNzLQqA6jD0oeWS0lNSJSxlywsTr6OcklEQSNXkZiuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lfj6AsLIW/HKZ8GZTtr+yOG3na0VybzWvXw6g+PIIqI=;
	b=4wepSI7JVAUaIw+x5qfg1bY7O8MZMOeV6zhTs90ztysPr9X0k/aaXLzFtcYl2ucf/m6c
	 q21MsYkxqfuCErh7glsRPY7ZLrcoXsmIg1yhtZLuyHDcoE94fy6egXLZVTeZStSCUd6gb
	 SWbma75rv0/TGFqv24hAqOIJFumNCthBjCf/O6IicetPgeBtakR1Y/0vgWUR1obZf5LTM
	 DVTwmE4Y4yaCPabmeyQHggaUqJWYze2+lA2RxrV9A0XbI1Cke8hx/zPHZWRUjYs2ZWBYC
	 4KpfncysOQmEd3XRp6sBClDRo5aS1XiklBE6YYVI6zTlHhQTg+l0cuAccqjly1QYpAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSr6cZOE;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCA2606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 10:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CCA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSr6cZOE
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ec2361c706so279400f8f.3
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 02:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503678; x=1798108478; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lfj6AsLIW/HKZ8GZTtr+yOG3na0VybzWvXw6g+PIIqI=;
        b=lSr6cZOEuFk/gluAyLiU/FuuwjFmRoyJ1HVED7keV6b5CLXk1CkzPBekQwjuzpOurB
         vrU4UK4NSxZD390Hh1D4hLeU2BDDjp2B1aTCLjgBpojrB9nrRAsNM0TjpEfU72NZINa2
         e+E5sEFxqLKFGK6tnLsDGlLQyZDaoxj8gT/1i6WXNaonBhgc9y4Z/skeLIYHUYNRMc/m
         6uLXB6eJKErJVYl9O9WWaeXvRXD8UolBuWKfQXvoGlgJa70Szw9yAcu3EnJkdBAauVzN
         x3Lfb4TbXj1LvHnhVfUeLmRWWQmxsUH1USW+nlNcF6Arr9gKZ3qmdKRY/Z0Bob2abYMW
         N/QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503678; x=1798108478;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lfj6AsLIW/HKZ8GZTtr+yOG3na0VybzWvXw6g+PIIqI=;
        b=e/YjgsQIxCQOk8fTSP8iyZ1MNYqovllphOPcFNWV2YOcxanUvOwbK4OahnFHvSz06r
         AcPn3cNOcbPT9NlZ6xFS8/MwOn3V9NWqm+N2vstGm+FjF3Z9RTeDIWaFVmM12M3kY4Di
         P5aZp/y6bMxeX40Yj/C1bCCqsL1AmL4rmlNjgE6+EW7YZFZdfkNPLN6cJ+4dNOzCo8KR
         fzL3ZPbZFfCGmlQvAgVPg3285+rYNb6OEotWn2namVHKqKqyXl+EIq6KCUnQAve6WQaD
         tjtvrYKrlP9075NslXxPoDboJLYzIR5FdfP+RhznJFaJ7ijxtM6TH+b4U+MnthQqLcFs
         cWgA==
X-Forwarded-Encrypted: i=1; AL+hErH1WXZSidS7pbGNKwQlgP/mFBzxBpjUdXdD1+ybQX9OEmfqvXXr5TIFgZpxvQrhmKxd6Z+DmtVZiHIgbMdXmw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEtET+QjdrQKeooGVJleEB95CvQIdozWyQ4YnySIN1kj1wCdFox
	tK0Dxq792TC4kaELswQY/534ld/2u3b5Opi+rPsYqz8zHlrE8HBiYNBM
X-Gm-Gg: AZFdTZciP3g3XmMPigNcnAEHLbLTPiSeyPXsMyu2D/VDz+WyMSoroLhTZrzpD0iwmAQ
	uAmgIT84CTBUyaWXWQ2MCZGpPD7ml0UPTJZ7TVyWUTD2Jpk5TuxNgLB8oa4j41qdA4KEAp82o9m
	lb04VFPsjobM2a3W+bmUqJh15hO/i1pjEJkw1+f468KQCbcc9lGsp4O8I+wX599Oqhr81cv+LnF
	zw8kKarpul/CMRxMvA65yTwyrctdQYthdJiyOUjuaFRpQ3ZAuTO1Y6ZzNp0l3pd76SgsUnRtnMC
	3Z9L1OANL7h19TBVUAO+T95z8Xv/Ae8rx6W7jfSw8SMewAZMGiVPah3BzE9w6ZudsrIMRMxtDB1
	vfhDtxYKovs3j2ZoxYVuTkvnLdgUMIwXp+iSHX+IPD+MkIbWTbQ1G0g5jh2nGgFWw2VGieSUbs6
	+xifRocDRyDExoEmInvpSbNjieCn5b48f5ut/it2sDGqSeLbnTTobE9drbt4PB5cOqYZopfzRKn
	JGW03llabiwUCb9WhmNe91PthzzLy4/ZVCNtntxdsrunovsXh1W8DksEGckTQRv6j+AOGvl2PIP
	G4vY04bXsyQN9FPb5ll7JFXKFQZ9I8tM5xCQ73BfE/XqFbFl7yXaYdXr
X-Received: by 2002:adf:e004:0:10b0:4eb:4466:be40 with SMTP id ffacd0b85a97d-4ec1d0db526mr1846599f8f.23.1797503677455;
        Thu, 17 Dec 2026 02:34:37 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:2f01:d976:1373:7a63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm14191002f8f.29.2026.12.17.02.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:34:36 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Mike Bazov <mikeba@sentinelone.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Andrea Righi <arighi@nvidia.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	bpf@vger.kernel.org,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the guest
Date: Thu, 17 Dec 2026 11:34:28 +0100
Message-ID: <20261217103431.1027392-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215155318.112500-1-mikeba@sentinelone.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb> <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com> <20261215155318.112500-1-mikeba@sentinelone.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 05:53:14PM +0200, Mike Bazov wrote:
> Would you be open to supporting externally backed BPF ring buffers,
> following a similar memory ownership model to Andrea's work, rather
> than exporting pages from existing maps?
>
> The goal is to preserve the existing bpf_ringbuf_* helpers while
> allowing host userspace to consume events directly, without involving
> guest userspace in the data path.

Hi Mike,

This would cover the data path half of my RFC and I'd be glad to see it
go this way rather than through map_get_pages. I tried a few variants
before that one: an earlier version had ringbuf.c hand out the pages'
physical addresses directly, which was simpler but more intrusive.
Another used a dedicated virtio device, which in my opinion fits better
logically than vsock, but needs its own device ID and VMM support.

The RFC suggests the ringbuf protocol needs no changes for a host
consumer: the host read the records and advanced the consumer position
directly in guest memory, with the helpers unchanged.

One thing worth settling early is wakeups. irq_work and poll mean
nothing to a host consumer; in the RFC the host just polled the
producer position every 100 ms. If the host should be notified, that
probably belongs in the ownership model from the start. I kept the RFC
as simple as possible, so I went with polling instead of notifying the
host.

Happy to review and test on x86-64 once there is something to try.
Please Cc me when you post the patches.

Thanks,
Stjepan
