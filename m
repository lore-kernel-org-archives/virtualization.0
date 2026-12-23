Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049022;
	b=BsEmLYwQwZbMh7EMu1O8WvNdWhP6sJkRQtvCd3FDuKRJQKACTfdSZvY7PflBi7U5fhFY
	 44N88yFxXByBbmpqNI1F/sDBORQ1UD4FqUApKAYNZkhJRZdwLpapoJIEXekZMObGH4Djc
	 iQk1g3bhzHCCRoP9QNGOEOCcG6mL5aeJdhY16z51t3UcJfqV1uOmOdvdOOCCkI6I915AQ
	 Sl6GtBZeFUWFve2aBCpFGAVEel+KIkVgrqHZdfS8QEuAox5leiLdJVpDrJ2bxvLFFl8CT
	 iYvp44edKcyEoXl2k9vLYudhoFzrQWfkAsv5atxqGaPlc6xmETN/uUs8L90/zsUWbiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=fCr1ulEPIEOcr2WuUXAITj8vqn7ZpqTKy5p5qEh5FFM=;
	b=WYk+JwTGsY1iuxvdZxXgHxp3lzERewPfCb/bxuwImHAqbrNEqvUEETe1JELSasG/qStR
	 ret8J+YLSSIlqRCPKpSH06piL8RmHU9m6pL9gw2UrS6VBPIN3LKGliFUsYp31rMqwlMkO
	 hIxQTl8x//AXh1cy85YwDqv5VdEcUOTSwsq1UWBk8HoPJ+SZPGEzbKl9XgEhdKxQfhjAT
	 kfjJ18BNeGgnflU7aZuwMbU0CVg6z6yV11tKgoJ9dlKPmU3yFgZRP+fjRZPCfAqDvWYMv
	 4gNbtGD82JwYLdF+rdg/rc8+SL0hx8fdGhxZIoNU3Lx78kBug/FTj8bsVpn9pke5Q/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ib3MYJzw;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38142606A31F
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 18:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38142606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ib3MYJzw
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso1549553f8f.3
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 10:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798049021; x=1798653821; darn=lists.linux.dev;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fCr1ulEPIEOcr2WuUXAITj8vqn7ZpqTKy5p5qEh5FFM=;
        b=ib3MYJzwl7FiStW0j7zrm3sJ9yHS1Gp+k775v+Bs+NviY/2Gd3JHc0EDmwb4NWWYvC
         1HIiUopzar2egZp5maUQuLtXD0KkrVuLJMPK2L8aP2Nxha3k8Z8ZwdmAhtYnbes1ElZj
         X4WJyIIZvFTS3CVXwCpbMGTTwSn8igf0K8YWzgkodd8H1Dzn5je/wtJ32g54XnG8FuAR
         pHWcGzLb91+4hLFU2qa2+QD2ABViv5FFi+BZm2cABRYkbVcVIDN4aEHvmlJ7mDUEHm7R
         2Rv5LQYqpq50t37Zk9cppN9aP1Z3gDnJuw8R9v/n+ktoMJAGVoXpizi8eAvGdehEzgUK
         l5Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798049021; x=1798653821;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fCr1ulEPIEOcr2WuUXAITj8vqn7ZpqTKy5p5qEh5FFM=;
        b=ckETkKyem1D+fxfl5qnBDhUC5qJ8rZRd4xYaVyZONv2NcYqJ2eG+PmnxN3R7oz7vmq
         WNyy3A460eVnVc0OOjBmhcd+YvP/XJhYxTnirVHcgJ99TJtem88nwva/4/Q5qDmMwCZH
         GO3mXm5PV8P+tFGTtppMofh84ebKjKzYNQgRT0xzODDKL+9E3Mr/4X72NenpyIq6vIGJ
         OPEbv0YXqUxbuLLumET9HUdNWA8BFjxmaTUTFN9nWIE/xnI7V0gyZ5vwvDPE5jkY7Osp
         1vzxgfbV2WV2XE1u7EmPvB0onI9HUuWLhv9HvgccloNf2XuID17JMNoyxccFMFdW2p6E
         856w==
X-Forwarded-Encrypted: i=1; AL+hErFFp38WsbVNK4X74yfLJ6p2C1LVYhlm8P94Txjcd7+WKKG0FORf2Oo6P93YPE+hl+sfzjWRUMjrSv85/RxhWw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGjwX5MPjYBE1xM2vrczlSmn0ViQ9GXsTI77kcUsex9e4gwWGtO
	REmaiwkDrKWNvhCfZyFOJzl2EMso2A2RW3dznfGEi2qqEWOONH6sQ+2Q
X-Gm-Gg: AZFdTZdkdJIBFyRq5Y46NnMWzAO6dR6yM4T1bnZrcF1PbQ1DVGgE9g/0z4nBjarHRcF
	UmuPQh2WVaES1ZXPCh2z7QsOi7G4+lHAFATohwQhdu0idTVjtn6u6UHE2FrCN05YCjVONrygmmp
	r7pexPG+SP1C9myUWde8D3mikup6PcbraaDgyKgl9X6ert3pafCaDdTgaAz4+8RsZ4wV7mWIOOl
	+ys9y7M9/58e/1lVeqy2sJMgynAgdF8j6J9YCUeOqW8LdPb7Yw2lM22FUHkQqj5xIj3BdlhE7yX
	fZbx0r1LoyPQ4RiSi9WK8ko/+gWuOn/AaiVHYDChJoh5AritUUmjuIVXp1eeb/w/O6ji44+Zkfm
	TuEnSqZz83bPWCV4G8C5cncP4H2ATEIn7asNE49m5/ImkMLjnYHvuOFgUUZDksa7E0dx1TNSze1
	XfOqUkCXy9HsEJm7bZTPRiLxft+CWA6LeGVmEWungDCCtRRviOrCXn73etuFVfFd8P2J0TtVmnS
	A6HuviwQwX+fPOV+gAy6Ofsww3vjvxwKqWBqCHcXxKRz1PKGqYq9MqOh7BSeAHDs54bpJn5HsGY
	KnOvUGTxW/xndGQdkBjVLrzJzgDKHruprcC2SzUg/fuuPCcLjH3tgytO
X-Received: by 2002:a05:6000:184b:b0:4e4:65d0:8e3 with SMTP id ffacd0b85a97d-4f00e1d8546mr12633072f8f.49.1798049020457;
        Wed, 23 Dec 2026 10:03:40 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:36f3:fd9b:9d6a:37c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm32273235f8f.23.2026.12.23.10.03.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:03:39 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Hyokyung Kim <pulpannie@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Shahar Shitrit <shshitrit@nvidia.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] virtio-pci: validate admin virtqueue range
Date: Wed, 23 Dec 2026 19:03:19 +0100
Message-ID: <20261223180321.1165935-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215065235.2180912-1-pulpannie@gmail.com>
References: <20261208165511.16525-1-pulpannie@gmail.com> <20261215065235.2180912-1-pulpannie@gmail.com> <20261220093650.152083-1-stjepan.poljak@gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi Hyokyung,

Following up on my previous review. Shahar Shitrit (Cc'd) just posted a
series [1] that fixes an admin vq use-after-free by adding locking
around admin_vq.info. His patch 1/2 NULLs admin_vq.info under
admin_vq.lock in vp_del_vqs() during teardown.

This makes the check in your vp_del_vq() redundant:

	/* drivers/virtio/virtio_pci_common.c (your v2) */
	if (info == vp_dev->admin_vq.info)
		vp_dev->admin_vq.info = NULL;

So, you might consider dropping the vp_del_vq() hunk in v3 and letting
his locked version handle the pointer cleanup. I have considered both
approaches, but with locking fixes, Shahar's approach to keep it out of
vp_del_vq() and called only when deleting admin virtqueues under a lock
works better.

Your validation logic (vp_check_avq_index(), range checks in
vp_avq_index()) is independent and still needed - that's a different
problem (device-provided config validation vs runtime race).

Just wanted to make sure you're aware of each other's work and aligned.

[1] https://lore.kernel.org/virtualization/20261222153907.3967572-1-shshitrit@nvidia.com/

Thanks,
Stjepan
