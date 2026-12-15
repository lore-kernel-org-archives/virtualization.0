Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350044;
	b=FYjrdCiNPo5Gw/fVooYKjKZowTBupWCvOM+UZb8KVTm074Il4v2JD4fRnAYVHB7AhRQE
	 Z4FSe+Slc1Bc8HWEPzsvR9s3p5H4Z1pdP0/k+ZbqG/cKzKp6ztHjyQje0bR6memgE3qiF
	 H3IFwzO9ImKC/GepCkVLHQmyFWJ44oRghH3wPSN+XikS57B3VGF4GLEXzGG6PiOQyJxJd
	 Ts2t3uaawS9URDHwk7i3KcJanZ26RblLsih9Po/hoQ+WyXtzQrEIqpMqHMEIzEqB7eRTo
	 pUDGF9xeZzaOJVO6EvWQO4oXTv/tTAXrLa97ZdlsaNAX7ZgKtbnKPAv70HbU2Bbnn2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=177ZqiaHawSKxHmQmIlU71zYalzJLTOqZWa6yd7rXoA=;
	b=HSyAWb6DDAR+oXqsDP6t51F4F0qqjQS8LDWyLCuA/imALEuZCoEWLez3Rr6y/kllnGWJ
	 v8MEoxyErz0tHYpoSmC0HEShnwMhH0Gcy0u00vvubUCo7ScutxB/YR03nkjaU4kr277ov
	 hj7oT+jbsoiQnMsHcSkNQqZ54dH91VSLr8Cd9beLCAXK+WyzJjYrD6NoLgh0QIOPNBoAO
	 1dgIzohiqbd9rGXu24P3Ae+buUwBvFBkbbOeij/kz2SrpANsI7SGRywhhL4X0hXbSRyTv
	 Rc44BCC28YVUsjfddcuka6L2tHubT/+9KFFkvyCBLpXyq92C6s4STQPzhi3d4KyMxHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sentinelone.com;
	spf=pass smtp.mailfrom=sentinelone.com;
	dkim=pass header.d=sentinelone.com header.i=@sentinelone.com header.a=rsa-sha256 header.s=google header.b=Z5Fpmuum;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B9A606A324
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 15:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B9A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sentinelone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sentinelone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sentinelone.com header.i=@sentinelone.com header.a=rsa-sha256 header.s=google header.b=Z5Fpmuum
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so910975e9.0
        for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 07:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sentinelone.com; s=google; t=1797350042; x=1797954842; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=177ZqiaHawSKxHmQmIlU71zYalzJLTOqZWa6yd7rXoA=;
        b=Z5FpmuumuuZCzQ9caXTWpG5DcjqPVTh8HcEfmscRU60QnmpMN9QIT4WagY37cYDGoL
         ulfZlI+xvxUUKbJgGH2Koe5Hh6iDgLwYiJRevykJr80KEyr1/zzZE5Iy6vUBt6AzjaVw
         zCz6sdGagb76xn2A8UDmUFxfcCXeixsornKS8b50ZotiVBloVSaeYqq62EFnnu9wEssF
         CFbYakg5OcfH6cfNM0kxwqCMFwux72XojGsrNM9kC2AIIlWrr7yzJl7h4FRhs3kr7eOh
         urc7ld1JLmD9bBPvg65p6xUCgc77g487l4mnbc1P1PlbjWb+OaFybi0IdZwZ12RuHIkR
         3/+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350042; x=1797954842;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=177ZqiaHawSKxHmQmIlU71zYalzJLTOqZWa6yd7rXoA=;
        b=zd+OBxSFriIigaxrMbYYDcG5HAh0qS69T1U8zy/iaZ8UJjGruj6Je8n06WejmUU/4W
         ujjb8dyA6DRsSSUWu5RUhIKu6Ig5j9Bpjz1Sh/IcZ6C5y9kbcCEatA9jVbLA2owGJJnQ
         jZiVAOVSh6fNog0rM6G3xnQzgdnkNwv/Lk/nhz/fOtuvtIR3T7P13ZnJQWDV9A+ZUu/8
         vXusihqSHOdrImu0kbG9cOT9F8vxKZfJHY+7bmY2Gkg2HGaRH5OuERRBpER2ZF9qWyON
         hgWbnRhR80GxFVq78m3/K8cThn04u2eOdIQ7DMOs1s3jvn995PXmKcwN2bZttQprr16b
         qlSw==
X-Forwarded-Encrypted: i=1; AL+hErGYI+vWO0DbfnrHwg6ImJ+EN/esRwhalSbVQsiDTgdWi+2bRvoqQpk9ORLx8bULK+UkT4Vm5dQiDffLA7ripQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHw7tPsxO6l0SXn4uyB8u+DzM2drdx0sRFIn7YI56iTNcECgttt
	yd9HQ2yOGJeqJxp4g/LHCjA14GNykvIfdjGentlEEtkQWJO8OLGfIGKQ+zcMvbBw2GM=
X-Gm-Gg: AZFdTZdcISjaHbgoMQ8EFbV9rj2t+BJp2edzuvWCmxiypVgbI8WWp1VNGz/FWR8FZU3
	At6tlu+1GzEpIlhA2ftUc+GzBIrsTnWOTxF3sP6IRFCnytbDQaVIZ9eMZrlvF4TPms6bHsqR6KH
	iieYpHizzyET57XA48OURZQZmXFZRgOIq7rCUswEcQ77+imn0Geo29JZe1blIawb+6JtBacDMmr
	XsSnuR2nQmPY3y01Jzb5naCc+8SiV/M2pk639pwUA+7Hq8fQHiAN6tFywHWWBtaiy5gykeZZiJF
	fCs6yf+FIcuLrgin80uAD2MkVwZr8iijp95Z75slEWntmpxbrzo/hM8+B+TAg/0i/1jFNoTdkVQ
	8LF4qFlEz5KuLk21+B9l68VC1NhpH22f6x3WLFkskr1M5aLko3D522nbuGhxfwrSqjTLlDsjiYz
	ROj+2vYrycajb7Yf+d1mVKnrTd9+KEcR1OMA03U0s/3OHEIbDqAVfjJ02T6NEtCQ9UlwWiKDHIn
	Ahb8CoNqDgjuZmXRLZMkE8q049Z/tFu1kNjcYpdVeYBd50NQ/8nRAWRleI4v+XbmBnVDcNk0C3I
	Dgz9AaAlbcif8ex5tBN2Np0kHwby1lrVPDvaW44oYGzkSkzTuQBmoOn4+S6uDcuWtqM=
X-Received: by 2002:a05:600c:3f14:b0:4bc:3acc:123e with SMTP id 5b1f17b1804b1-4bc3acc12c4mr169829885e9.2.1797350042330;
        Tue, 15 Dec 2026 07:54:02 -0800 (PST)
Received: from mikeba-Virtual-Machine.. ([87.58.82.119])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm4829246f8f.10.2026.12.15.07.54.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:54:01 -0800 (PST)
From: Mike Bazov <mikeba@sentinelone.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Andrea Righi <arighi@nvidia.com>,
	Stjepan Poljak <stjepan.poljak@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	bpf@vger.kernel.org,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the guest
Date: Tue, 15 Dec 2026 17:53:14 +0200
Message-ID: <20261215155318.112500-1-mikeba@sentinelone.com>
X-Mailer: git-send-email 2.43.0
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
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

On Fri, Dec 11, 2026, Alexei Starovoitov wrote:
> No need for map_get_pages either.
> Andrea is working on sharing arena pages between host and guest:
> https://lore.kernel.org/bpf/20261205100518.687948-1-arighi@nvidia.com/
> With that the prog can write events into pages that the VMM maps.
> The agent only loads the prog. It doesn't have to copy events.

Hi Alexei, Andrea,

I have a similar use case with Kata Containers, where we can rely
on a cooperating guest userspace agent for the BPF control plane,
so there's no need for a kernel-side loader.

Andrea's work looks promising. However, using arenas directly would
require reimplementing much of what BPF ringbuf already provides,
including variable-sized records, concurrent producers, reservation,
submission and discard semantics.

Would you be open to supporting externally backed BPF ring buffers,
following a similar memory ownership model to Andrea's work, rather
than exporting pages from existing maps?

The goal is to preserve the existing bpf_ringbuf_* helpers while
allowing host userspace to consume events directly, without involving
guest userspace in the data path.

I'd be happy to work on this if there's interest.

Thanks,
Mike
