Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735383;
	b=Y4MRXacsENCNPRI8sjlui426MlKYcPFD8egwxwzjMNF0JUKfsJAgD2BZyoG023Hu09Cn
	 Ke2BnG187McLqb/FnpRzrJeDEwXUYfJnZoauQxFSowH05A4xoWuOqKjDyodlHH/I6dyan
	 xGlpN1BDQWEENoSVSfT3Byks2XpVi79a+aBWu7Qt1YrloJW5c3hIUAbLJ7X6qzEw96pVp
	 7/7M/WOdMFesokAw7lwrwwJa7PHcgDldJe9kA80gctNWMB9IanB2cRgfnhLUgAzcb9Mt0
	 GpbTCFkYxjxz77LEayOdKJpjQ4zRH2nPQ8yx8uVrkPbsJrA5VksajHgP/5a07S9fMSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735383;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4Y5y+hkMTJUPyYytrWsERPM+WqDlwt/4II9Sg23RDgY=;
	b=LmwAMTNLptFK/zFoCjamw9A7vvO+gW1pLtSRL23q9zZWrS9wO3rBEq3RTOBUqeJJjeTv
	 XJ3fPqyO0ZP2pUcpQTym0Ob42KTmuCgzSse8o3PYTr7xHYWeW5Z0g+j3r0dSA5TM+vb7p
	 cWc7sxZw595g7tbckNG+8J0m4d7DJnnW2YOwpBPq19ycbx8ht2/JLRHe+B+i3wXpKbo8K
	 U2uVARI+zDDIwsFJu8//BGmI6fL/BRTWbuK+WPxbdqWl+zkOZSph8tMaknZXpTSnJEj8L
	 wOJ/8Tjti6sqr9ltfc7AkXkrzaX53tAD0TP9y2C6erLEx6MY0NVyYqyNkSHb/9gkYcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dUL+hfjc;
	arc=none smtp.remote-ip=95.215.58.174
Received: from mta1.migadu.com (out-174.mta1.migadu.com [95.215.58.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD502606A335
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 13:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD502606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dUL+hfjc
X-Envelope-To: virtualization@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=YI3Sjd9aY6Hrq/i2r/dXWFrf6/TK0UlvD2G3obEztIQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796735380; v=1; x=1797340180;
 b=dUL+hfjcamMjXANYS3i5juvL1HtskhGSInMbE3b3Q5rIzvWtmXZuIxy5Ipc/9tBOVj8lKJLn
 2slCf5g+8VSTcAd5LSlm9SAH7V1cMbcNBs51uGISts5gAHI3U+kvxNOr7qBGWUgoFxvCizeA0sH
 UvlPDMrGxRyFNVMzJ/PJWL0o=
X-Envelope-To: virtualization@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id d0c1ab26e4f75b21;
	Tue, 08 Dec 2026 13:09:40 +0000
X-Mizu-Trace-ID: d0c1ab26e4f75b21
X-Migadu-Flow: FLOW_OUT
Message-ID: <ad84020b-eb2c-4707-ad3f-264e1fe1d27c@linux.dev>
Date: Tue, 8 Dec 2026 21:09:34 +0800
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: cui.tao@linux.dev, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 Bobby Eshleman <bobbyeshleman@meta.com>, virtualization@lists.linux.dev,
 kvm@vger.kernel.org, linux-mm@kvack.org, cuitao@kylinos.cn
Subject: Re: [PATCH v4] vhost: account the per-device kernel allocations to
 memcg
To: Mike Christie <michael.christie@oracle.com>,
 "Michael S. Tsirkin" <mst@redhat.com>
References: <20261203120106.2607381-1-cui.tao@linux.dev>
 <20261203124505.2613641-1-cui.tao@linux.dev>
 <d5046f1c-6a04-45dd-b46d-47e21cefd6d3@oracle.com>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <d5046f1c-6a04-45dd-b46d-47e21cefd6d3@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Mike,

在 2026/12/4 06:11, Mike Christie 写道:
> On 12/3/26 6:45 AM, Tao Cui wrote:
>> From: Tao Cui <cuitao@kylinos.cn>
>>
>> Everything except the worker struct is allocated with plain GFP:
>> the per-vq iovec and log arrays at VHOST_SET_OWNER, the memory table
>> at VHOST_SET_MEM_TABLE whose size follows the user supplied region
>> count, the pending message nodes, the vhost_net/vhost_vsock device
>> structs with their fallback to vmalloc, the vhost-scsi device struct
>> and its vq arrays at open, the per-vq tag bitmap and command pools
>> sized by max_cmds and inline_sg_cnt, the target array at
>> VHOST_SCSI_SET_ENDPOINT, the vhost-vdpa device struct and vq array,
>> the per-asid allocations, the mapping file, and the GET_CONFIG buffer
>> sized by config.len.  The worker has been accounted since the
>> vhost_task conversion.
>>
>> A container that can open /dev/vhost-net, /dev/vhost-vsock,
>> /dev/vhost-scsi or /dev/vhost-vdpa, which device plugins hand out
>> with passthrough, holds roughly 150KB of resident kernel memory per
>> device after SET_OWNER, and a vhost-scsi device holds a few hundred
>> KB more once its per-vq command pools are built.  Charge the rest the
>> same way the worker already is.  Per-command allocations in the
>> request path, the per-entry IOTLB map nodes, and vhost_iotlb_alloc(),
>> which drivers/vdpa also calls, stay uncharged.
>>
> Why aren't some of the IO path allocations changed? For example for
> vhost-scsi vhost_scsi_copy_iov_to_sgl()'s alloc_page? If that uses
> GFP_KERNEL_ACCOUNT will it be charged to the cgroup the vhost task
> thread is in?

Yes, I think the vhost task is created by the device owner at SET_OWNER and inherits their cgroup, so an ACCOUNT charge from the worker would land in the opener's memcg.

The I/O path allocations I left out on purpose: the copy_iov_to_sgl() bounce pages are transient (freed when the command completes) and they only hold a kernel copy of data that is already accounted on the user side, so charging them would roughly double-count a command's footprint while it is in flight. This patch was really about the buffers that stay behind per device.

Please correct me if I got the reasoning wrong. And if you'd rather see the payload side accounted too, a small follow-up is easy enough.

Thanks,
Tao

