Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979888;
	b=aNPveHhkIR63LZA9rHn2rbSqyWs8AAb+BcUYam3vGN8ZMO0JPeBOf04fLuYZSBlI0wbf
	 9VBD72+zUYe04B0Fv1yioO3inPNFEkthAprVlK+5n58B7msPO+d7Xu1nQwIOu5s3nfYR4
	 BwgnSTF2SmWyzQwbk69iqVuWzwZaXJO82J7qo48zwS4o7YrDY8Fc3hzhC1I3To8Lp+PFt
	 0kvBJFIH30+sl9iKhOdRp/ON8T+XLbH3st05uYaMep1ljIjzszRxpXOrGwjcU6z5ywh/Q
	 GUKC8jijsHzaCO3w3qhgnlm4z6Efy5ljmeJpL7/8Roj0R5El6lJXPHlFJ4AWc+RveTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
	b=ySDR4TEPRp5YoarKmmB3JeOKHRSl5KHcKreceeGtIuAcbqAyV6gg/vPqLtIPXgurcVmN
	 aVP/jo+nBTbn7PJ1WTQERU/bNqzfDnt83qysU6NAndJyGkklarMKol/iEASMfImDUYK0j
	 uomDxuN9c1QZdNeJJyTRzAvFJ4GLsp61ootQy7dN9W6iRzpZS5BICRi4cAGARQXg3VaZq
	 eOmRq60XneKcgFrU/Zkk7LVd4kJfMHkq4mKdoq4J0dndSLfgURK6AODO1V8OBRuf5vtCX
	 WUkH/sUPN2+rf6aPzgRbOkoYY8wLd0pvjSxPQ2PDCKlPNk8dVnEwGh+NQpyN8WzS7oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJcJen8B;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845D5606A336
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 09:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 845D5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJcJen8B
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso7115015e9.0
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 01:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979887; x=1797584687; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
        b=iJcJen8Buv/K4HWqPMuiE+7oCAc3aWS3EitaSCg2Wp8ShM51jvq881wXYfhju97Jpk
         lYMD6jxsUwL1anhPe8tDxb8FLgNDWNaxJ69RYAtinMMsyqyH8OxOiHbiFd6nGEr4ygzh
         76o0t/Zxf8SItUqhM4nIWrUPPOOLQ+Qu/3+wtgT2978NnOmin75GU+JwhAWQUj+VLbeb
         gHkbRUVRkMbzMQLX5AeKD1DBVyZtJli56AXPz6WmQqjHNraxrTcei4HQWe+vLY1yRYcE
         E5gaIJSDjpb1pRcOPVb+Konqey8YSGelRmtqIJ8btQQhl70qCA6yJ21HC52HhZIioL0u
         qIMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979887; x=1797584687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5nqRD22+M9tB2QmwHQbd87Rwzm+mZygLkUi2zWiPlQw=;
        b=S8JQTCXgywlQ741LrE7CH6Pz2b7zwABrEIw7XM6MYqbP8EKIYGBmbDjAQDi3mPvw/3
         0BQANf8j5o2sMoglF3AMgxSc2CJvvG69xOZ/bjNDqXntD1ZLMI/BuPxFXW5RTq/BPQB+
         qrf6FMs9bgHMJHqyzV25aUaVZjqRUggPwRcvTn5Yu2JuwTkLhTJ9dhNcgav9D54LtNVc
         1bGs9qeCMd6GIuW3uZ0LUIiieBroQu+ozaGLcEgDB21fS+u6ZDDowBr2Zu/iFmwbaBwT
         USWUMT5Tq3FzsdeJKDA5/14A1TgAEKU8cHW26s9Cw0snVm1vm5Zc4fInVd2LeaCQIKXJ
         9jgw==
X-Forwarded-Encrypted: i=1; AL+hErHDz+msOSZFa4A7CAugXcdE71PTN81GpzmF8FrYqT32X3WQI4fCBOhbLUvq61PP5J7b5zRKtsnfP8uylF9tJA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8+kzNGnKXUr10yz1hdY/RguR3GGHv8WS9NirENMkyHvMAFZIWW
	s7OV8ONB8/rM4NzcvociPLHCyaA/joVbMOM3gWePTOow8cDi2cpc1B4z
X-Gm-Gg: AZFdTZc4AguAQ77RLrkCTXFGZPVQuDKZOGIFGkn6N4qyn19CSKKWch87sUXy1t1Civ+
	UynY9NRqT0irpxOFtIEvCwEAXktAzJlJeiu/o0bhl6DkfMfBrKjCdha9MwBFc8a++TrQf65amhK
	Z6xAYun/VXRnG37xpLbVVy4YynN22JYgay23yAEIMKo0WT3K40ONVjBHy6ZIyHapvuJ97At8wWF
	e/g9cWcKfzASDlaXXmj0VZlxfWlTGZtSVSxO3g4CLnA0cMmeJG9hf4W9y3J/7UK8TmyFBvOv8zZ
	jNft3kSC/wMcBtQRbbetWs7DpN+bckyaYfgrff0KvdKTe6r+kv0PJs5zV2zQp/7WiLRgENptDJu
	wpOBW+X9vtx5wzPlMCfBan6SV+O1hUAiD49bL7vPXBcnmDt6fiMnz/dNTX783zzr0VFUBysTpMk
	UbTNdceug5ek2XfYfs26Ch0lQZUg1sJlD7EHMYBUhIulNaKBWse6PBOBKkbxoSJTrHYN0XY6qQT
	gOv2ArfuoRlwzuvUHHUMUaquqN9IFL1zvcc0rwKi7Pw5oPGp5qk9YdrxJi8zvTuAKymjYALnsQH
	M1sqVEkOHg8jnvWiMc2Z3HZ9EX6IlpgEpmuuWzph6k5NTgfYvtL9L6Rd
X-Received: by 2002:a05:600d:2397:b0:4bc:2675:3733 with SMTP id 5b1f17b1804b1-4bc27a12dbbmr23853975e9.15.1796979886727;
        Fri, 11 Dec 2026 01:04:46 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:58ac:63c1:646f:5db9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm26129675e9.11.2026.12.11.01.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:04:46 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the guest
Date: Fri, 11 Dec 2026 10:04:39 +0100
Message-ID: <20261211090439.591118-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb> <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 09:03 PM, Alexei Starovoitov wrote:
> Agree. We're not going to expose kern_sys_bpf() to the host.
>
> No need for map_get_pages either.
> Andrea is working on sharing arena pages between host and guest:
> https://lore.kernel.org/bpf/20261205100518.687948-1-arighi@nvidia.com/
> With that the prog can write events into pages that the VMM maps.
> The agent only loads the prog. It doesn't have to copy events.

Thank you both and thanks for the pointer to Andrea's series. I will
take a better look into it.

I should have been clearer in the cover letter: copying events is not
the main reason for preferring a kernel-side solution, it was avoiding
the userspace modification altogether. Joel, you raised the same problem
for Android guests [1]; is it still one you would like solved?

Two questions, so there are no misunderstandings:

1. Is the objection to kern_sys_bpf() being reachable from the host,
   or to the host loading BPF programs into the guest kernel at all?
   If the former, would a narrower interface acting as an intermediary
   between kern_sys_bpf() and the host be worth discussing?

2. Or would something without BPF be more acceptable: the host
   enabling tracepoints or kprobes in the guest, ftrace-style and
   reading the trace buffers over vsock, as virtio-trace did [2], but
   without a guest agent?

Stefan: the confidential guest and lockdown check makes sense whichever
way this goes, thanks.

In any case thank you again for your feedback.

[1] https://lore.kernel.org/all/6595bee6.e90a0220.57b35.76e9@mx.google.com/
[2] https://lore.kernel.org/all/20120724023657.6600.52706.stgit@ltc189.sdl.hitachi.co.jp/
