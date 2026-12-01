Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131401;
	b=b3YXRVi3SbaZrUB4QYm6KVz97wC7twY0XCuEqdjZS7YxRGSVzA9WpnrNWlZbz6rl810W
	 gMBzo52tLFodt9uEypj0e0NVXSJCrpAqH66ekv5ml3VoSFhECIFe9G5VCmv2wtdRpJZn+
	 9MX5v/zS2/SZfkGSOe9eONU5dZuMJ09GIjI+h9alcevq2vbzIy35f4pjvVC6OQeutSsMk
	 Us2pp1QADFQi9Evn/3ekmijmEfjHgwhVhAKA0prNlMU9K2hT5ZzsS3L8EGgesSjHZ36hy
	 PwoUze1J0uzaK7oiQaSMtVt1q24QI1xp8abHWO77UTKiPILVR0Vgtc0p7YnqqLUh6dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131401;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CVDos0ZjfTmaMEpxsbRPXCcwFebcONr7kSp4HqowBF0=;
	b=2Bhg5ZDZ2KDupNttCFpf8Jl13XFf7J4EdVogGUX+QuOAKLzG0G6esZ5Vv110Pf/8Koj5
	 WFRPwZ7aHjtdjR7LxP2FgVV5FyU4IEm1WrNCimIo3dfTBbvBo1s5JeO5uYpe6Q3Di7oD0
	 znCI4482w+Pjp0XvST5wTwAcCpsVNXd64CRcE42t4xvC/QGFvJVAdB6fQLlgf0Rqx83Kc
	 NoPix3Fso95Y/0VWxuU3GPI6yjrlJhaepUPpTmacp44VxyBwP0WcpjWQpWWIb+2lyi3X3
	 rJzknGi3MnRQXkPNa+KY6+dYSPdnAS3tQTMXIVi+/KP3SS+nGRvUD2acbeDB5ob19Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DE6606A32A;
	Tue,  1 Dec 2026 13:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6DE6606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 5d05312eed8a11f19a56ed5b684f684d-20261201
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:2c1d70fb-273b-4551-a56e-d75fb323172f,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:3d8eaedbc986299ebfe154b5761ff657,BulkI
	D:nil,BulkQuantity:0,SF:80|81|82|83|102|865|898,TC:nil,Content:0|15|50|99,
	EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OS
	A:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5d05312eed8a11f19a56ed5b684f684d-20261201
X-User: liwang@kylinos.cn
Received: from [10.42.16.85] [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <liwang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 395825907; Tue, 01 Dec 2026 21:23:14 +0800
Message-ID: <0fc9dab0-862e-45f4-a455-f1fa2bc82a35@kylinos.cn>
Date: Tue, 1 Dec 2026 21:23:12 +0800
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
Subject: Re: [PATCH v3 5/5] virtiofs: fix forget leak on submount unmount
To: Miklos Szeredi <mszeredi@redhat.com>, fuse-devel@lists.linux.dev,
 virtualization@lists.linux.dev
Cc: German Maglione <gmaglione@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>
References: <20261201105855.430993-1-mszeredi@redhat.com>
 <20261201105855.430993-5-mszeredi@redhat.com>
Content-Language: en-GB
From: Li Wang <liwang@kylinos.cn>
In-Reply-To: <20261201105855.430993-5-mszeredi@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Miklos,

On 01/12/2026 18:58, Miklos Szeredi wrote:
> generic_shutdown_super() clears SB_ACTIVE before calling evict_inodes(),
> so fuse_evict_inode() skipped both the FUSE_FORGET for fi->nlookup and
> fuse_cleanup_submount_lookup() for every remaining inode.
> 
> For a full unmount that is mostly fine: FUSE_DESTROY has already told the
> server to drop everything.  But a submount unmount takes the same path
> with the connection still alive: fuse_mount_remove() returns false, so
> fuse_conn_destroy() is not called and no FUSE_DESTROY is sent.  The
> server then keeps the lookup count of every inode of the submount for the
> lifetime of the connection, which can be arbitrarily long if the parent
> mount stays around and submounts come and go.
> 
> fuse_submount_lookup is worse, because it is freed nowhere else: the
> object and its embedded forget are leaked on any unmount, including a
> full one, for every inode that has one.
> 
> Queue both regardless of SB_ACTIVE.  On a full unmount, and on an aborted
> connection, fuse_conn_destroy() has disconnected the input queue before
> inodes are evicted, so both fuse_dev_queue_forget() and
> virtio_fs_send_forget() just free the link; fc->chan stays valid until
> fuse_free_conn(), well after evict_inodes().
> 
> A failed mount is different: sb->s_root is NULL, so fuse_sb_destroy()
> never calls fuse_conn_destroy() and the input queue stays connected.
> Anything queued on it would be leaked, as the forget list is drained
> only by fuse_chan_abort().  Nothing is queued there, though: the only
> inode such a mount evicts is the root, which has no submount lookup and,
> since commit d34e012c92a4 ("fuse: don't take a lookup count on the root
> inode"), no lookup count either.  That commit is a prerequisite for this
> one.
> 
> Fixes: c4d361f66ac9 ("fuse: share lookup state between submount and its parent")
> Cc: <stable@vger.kernel.org> # 8ebc672894c3: fuse: don't take a lookup count on the root inode
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
> ---
>  fs/fuse/inode.c | 34 +++++++++++++++++++++++-----------
>  1 file changed, 23 insertions(+), 11 deletions(-)
> 
It looks like this patch touches generic FUSE submount logic rather than 
virtiofs-specific code. Since virtiofs enables auto_submounts=true by default, 
it benefits here, and in principle any FUSE server advertising submounts could benefit 
as well. Perhaps we could change the commit title prefix to fuse.

Reviewed-by: Li Wang <liwang@kylinos.cn>

Thanks,
Li Wang

