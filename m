Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917278;
	b=LU3LAVCQExhDeWSJxIJujJE2/W3KtKv3x09/ynSPDI+k0QnC4bvkmqlQvoWid0lo3Fo2
	 EOc11qgmT9wVWjU4Q0aLQQ1JHmtIj4tsEnARH8tIbBxyAtvwSUQXVaNdNP8pjTmeDuqmP
	 n/nyf6Qm3R0OQUZW4kIV1Gv4SOvgoZzlbV7H3yzHcGwbRotS61oiJXn2bD1PdD0idl7gN
	 qYocNjwqHoslMEpP/W1OGl7PVW0O9DcGqh3d8cXQPbMm4wuLCOrVQPzecFWreSwmSp2L0
	 QoS/p5vWeqhhPfE0ACWjMkhFbY1KVTUxBz42393CbN2uCHNMmlxIBtS+eABk5MoTzow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=dHLPabQuk08MVma7BlXSIQupOJAstNdBwuNRHKHgY4E=;
	b=lRrF0Qd16GD7jvTlIdy7gcpL4kMhZuDec+qi820JUys3Bcs2xV8Wn14FG1JKo15DK2ge
	 mO4iEAzDHi4wr1lcs84Rd7j2C5p6CynMtYNnj7Bw9s1wbOhsF0rKAUcxKV3px93YQs0Jz
	 3X84uSk71oxII2bv16y8cXc5EaBF6sU2MSAXn07AZImPJiYLMoQs/OMfYvritnH4snkCj
	 9FpzAQ3Wzff/Gi8Tjk9W4nkgQStUwk05ziMIkoAK1ZkAFy3tmjJs5ZKgcr1VwZYO3K0aH
	 71aFEjv9CT4S8QMN2Xih0ZWU0ichW2p+vy8fMBzUvv29SybFkxi5bZBZPX8QCh3KcKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MK6QLyEF;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF41606A688
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 15:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF41606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MK6QLyEF
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf7625cso901959eec.0
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 07:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796917277; x=1797522077; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dHLPabQuk08MVma7BlXSIQupOJAstNdBwuNRHKHgY4E=;
        b=MK6QLyEFiKkkUTg+QqYNwvqX7vmyLc0Kpy+gPtkx4zXcjlZ8mL6jKKfB6lPYlrd3uy
         hXzilzUM3DkyUBV+dslWk9dozY2eAeHo3i1VLaaxoxHynA6pucNQZiOedp+ICA5kACPk
         m80XkaUINSJkLYMbygIhS2dzgJBeHzI0IxyY15tPBEl+kddawIZzXT6+fUAftwYGXNYa
         afg4j9kNxZkxMuy+IhpmjnWxArfNK+A7EBPdWZqbFR+9RFjIsWx/lmYV517J9jZPmOA7
         I3+rTdefYDPdi/elRvzIsXWMhJW/TC5TcXGNwPoRcw8RcqZIyI3313PDi/xItAk4SM6y
         r6gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917277; x=1797522077;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dHLPabQuk08MVma7BlXSIQupOJAstNdBwuNRHKHgY4E=;
        b=wkfvd/Qv732z6gj95Beh2W4fX3enTLlvb0KTvqRLhmmxXYBhDFUNM/NIVWxLGGPVoF
         zNPs001zSEBxuzCYyGNew7l7MPG9uOz1xcE6lrHJZhKFTQ2EC/a46IzieHIlqmk54zfW
         sODTeu8ugAeBf3a4SM/9zLo6zScyxj72KfOhwmSFcHfKZaEV35QEKgGDcDo96lfo1a7w
         2bk12IQ6BrC3FLcH95Un8co91dOhsMYIwnELEdPo5dg2Qe6gdiJo7Ug/sYt3UU3iDefi
         umydW9+LSkUdZKAMwv8YJnbFbbehaiffmtTdzl/WKSOUX7BeZ33Le87/IqRSeichMjBV
         hhmQ==
X-Forwarded-Encrypted: i=1; AL+hErGj0SSLwVX/p6bfmgmzP6aB6v94X5QFxop49kar1dc/pl/HC+vyanMsGj1QcnVnR0fasHSChCqwh+N1n9GXNA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGiuEqwvGfcYgTp2zrYmze1hFsyG2cbdz2M+IVZiqgA77NOtAKI
	0s+fHttBVd2/YV27CA7W9IPhhb8nEJvhQVnrnJ4UzSaThoaRqEKFiykAxx5H6kq8CyY=
X-Gm-Gg: AZFdTZdpVLLiZ0GNqZ4EAEd6EH/MUCyYrjo0fEVPBuUz53ylZ3kEep3pK/+F/1d/jPO
	J+scNgvko4xXXI4P7FZWbmlEMjk9tYeIocfjuKZP9ea9x4gYTsPGfw4CCFo8DufaVjqUdRzmbtC
	aExsQEPxmysDhIu4JJXO3lpdyMcnkqDUU7uJBzYISXZhLrn1vOaF5IyRVmblTJB7ejzf68Gb1kM
	6vtTnsHv4y9SBYQ8fs+v1cX/TUh7DU1SRxAFvowGQsmeYTfz+ReJ8VhTZe2MoPbBOneTMgAxD/O
	dU5pyp6zM8xJtOIWCswiKIWZ4XikuT2XwkSX5UsCOVgAGr/G6Mnr+q7ygjAVSvaIwwuGsSSsesk
	/ckjRSNYtwxPD0Nw4Lg3QQINAJ9AimGnssAJ3MH6Vg1TUJgqT5lEBsJvFrwzDbHrhjQwqRHnLzg
	fisWdc92IDb9zhRKpnUfJbGJtDe4mh8VbQ73EH2B5pb/9GsC8y6ZsVYReLzMxL6lIF9kRwgDl75
	IDEtrbbMQITb26JwC7qDyiPLcz8MOi3bQMeNkRhMczbOkDb3Qy1kXlAcCTIeDF7/wVZTxpyd5PY
	Mzm/DoAchQF7LO/5t0kZUlDyvp0sGfyhfFRRCGQ3e8HQcfHW1i4v6qnyGU7PqCiKun8mnKeqsMu
	TyuPrKknn6+QCVdoMHD3flzR9im01AGyg/rHHhRAEdg+3OvpZ
X-Received: by 2002:a05:7301:f81:b0:387:4ed9:405f with SMTP id 5a478bee46e88-389bc59e477mr5732513eec.24.1796917276876;
        Thu, 10 Dec 2026 07:41:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm40756459eec.3.2026.12.10.07.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:41:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, virtualization@lists.linux.dev, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261210103241.94739-1-yanhaishuang@cmss.chinamobile.com>
References: <20261210103241.94739-1-yanhaishuang@cmss.chinamobile.com>
Subject: Re: [PATCH] virtio_blk: restore the cache mode after a device
 reset
Message-Id: <179691727596.31811.15291118812720341325.b4-ty@b4>
Date: Thu, 10 Dec 2026 08:41:15 -0700
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Thu, 10 Dec 2026 02:32:39 -0800, Haishuang Yan wrote:
> Writing to cache_type changes the wce config field of the device. The
> reset on suspend or PCI function reset reverts it, but the queue limits
> keep the mode the user set. After "write through" is set on a device that
> defaults to writeback, the device is back in writeback mode on resume
> while the block layer still sends no flushes, so fsync() returns success
> for data that may only be in the host cache.
> 
> [...]

Applied, thanks!

[1/1] virtio_blk: restore the cache mode after a device reset
      commit: fe225321b902907bc112577b33b0defd255844f2

Best regards,
-- 
Jens Axboe



