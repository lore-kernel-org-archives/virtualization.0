Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477708;
	b=ad11P5x2Rnsla2jls07cXrdQc9C0qmBZyG1WigouYfkSCMQdDZzh8UbTamRy75PBbJIR
	 FcQxIn+DRYtfdiLLgGrLFScaKuvPCDJAw8TtacpVj+rubmIHZqxEeRov/WPDcDw0iXXEH
	 KDLQtgDjhsJexC+6+w+7Xe+XkgmQcU86E/Q/Tnx/ml511ulDYz49dXB+9Mvnp+TqvVRK5
	 0X71AyISZsoUEol1/fsA2iLJhf9q11qmQcB8wMpHXcFEXfuaFL6SOPhklyTfiqZczGygI
	 fPtSIcaQjU8bfuNQTt9Vp57AGYdRVN+hoF+O4ArTjT4SG/sCjgfkjOLQiUYfGAbfFsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477708;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=N4a0WIm+GPJXHHb4xCKUlqqvgwl0seYtB2Rg9qijn2A=;
	b=1R9QXZgHl5pdAwWtM9U9x0mLa0LGRiyl5NcExuS75Deada+Dr31Uf/slRLO4tLpof7os
	 7cCVN5THhWAHEUD3sudQ1spZpwia5T0uHzx3LvcsSx5SDSMsXDNM08x/X0Q/xc5DZphko
	 OCjMWeuPLMAsiulPJpjPXR4VpHkTh6MVGRbjPPsfHCFBwNm7Nt1uvwg5jAIeBmi8hMFi0
	 qxFmOHl4gzv+Vr4PBaZ5CoZekunbxFpqklMV0oCe/6D6/H57OsPnoZaq55UGDMaPZHhMx
	 HBw/Po5UK1KBWEkgROJt42cKnAuqlermpE/gOFUydcnU7SvsoW7uh44h03nKIKmBpIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B02A606A321;
	Thu, 17 Dec 2026 03:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B02A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: f824bfc2f9c811f19a56ed5b684f684d-20261217
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:7493075c-e038-4f66-82d5-d7ae401000f5,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:7db8b62,CLOUDID:4e10ac83d61bb5391a1a08ddea46aa6b,BulkI
	D:nil,BulkQuantity:0,SF:80|81|82|83|102|865|898,TC:nil,Content:0|15|50|99,
	EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OS
	A:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f824bfc2f9c811f19a56ed5b684f684d-20261217
X-User: liwang@kylinos.cn
Received: from [10.42.16.85] [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <liwang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 2072444135; Thu, 17 Dec 2026 11:21:37 +0800
Message-ID: <cb126765-2281-4cbe-ae21-9724f9f546d2@kylinos.cn>
Date: Thu, 17 Dec 2026 11:21:34 +0800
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
Subject: Re: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim
 sends a FORGET
To: Chris Down <chris@chrisdown.name>, Miklos Szeredi <miklos@szeredi.hu>,
 German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>
Cc: =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 fuse-devel@lists.linux.dev, virtualization@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 kernel-team@meta.com
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
Content-Language: en-GB
From: Li Wang <liwang@kylinos.cn>
In-Reply-To: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Chris,

On 16/12/2026 17:52, Chris Down wrote:
> While running memory pressure tests in VMs with a virtiofs root for
> another series, I saw this warning from both kswapd and direct reclaim:
...
>  static void virtio_fs_hiprio_dispatch_work(struct work_struct *work)
>  {
>  	struct virtio_fs_forget *forget;
> +	struct fuse_forget_link *link, *next;
>  	struct virtio_fs_vq *fsvq = container_of(work, struct virtio_fs_vq,
>  						 dispatch_work);
>  	pr_debug("virtio-fs: worker %s called.\n", __func__);
> +
> +	spin_lock(&fsvq->lock);
> +	link = fsvq->deferred_forgets;
> +	fsvq->deferred_forgets = NULL;
> +	spin_unlock(&fsvq->lock);
> +
> +	for (; link; link = next) {
> +		next = link->next;
> +		forget = kmalloc_obj(*forget, GFP_NOFS | __GFP_NOFAIL);
> +		virtio_fs_init_forget(forget, link,
> +				      fuse_get_unique(&fsvq->fud->chan->iq));
> +		kfree(link);
> +		spin_lock(&fsvq->lock);
> +		list_add_tail(&forget->list, &fsvq->queued_reqs);
> +		spin_unlock(&fsvq->lock);
> +	}

The worker allocates all virtio_fs_forget structures from deferred_forgets 
up front before sending them. For the test case mentioned in the patch, that
could mean allocating up to 200,000 virtio_fs_forget entries at once.
Under memory pressure, the worker could end up waiting for a long time.
Instead, we could allocate and submit one at a time, since the existing
logic already handles retrying when the vring is full via the completion
callback.

During unmount, virtio_fs_conn_destroy() sets connected to false on the 
hiprio queue before calling virtio_fs_drain_all_queues(). The drain waits 
on in_flight requests, while the worker would still try to allocate all 
those FORGETs that are going to be dropped anyway. Under low memory, 
unmount could end up stalling unnecessarily while waiting for allocations.

> +
>  	while (1) {
>  		spin_lock(&fsvq->lock);
>  		forget = list_first_entry_or_null(&fsvq->queued_reqs,
> @@ -1299,25 +1334,26 @@ static struct virtio_driver virtio_fs_driver = {
>  static void virtio_fs_send_forget(struct fuse_iqueue *fiq, struct fuse_forget_link *link)
>  {
>  	struct virtio_fs_forget *forget;
> -	struct virtio_fs_forget_req *req;
>  	struct virtio_fs *fs = fiq->priv;
>  	struct virtio_fs_vq *fsvq = &fs->vqs[VQ_HIPRIO];
> -	u64 unique = fuse_get_unique(fiq);
> -
> -	/* Allocate a buffer for the request */
> -	forget = kmalloc_obj(*forget, GFP_NOFS | __GFP_NOFAIL);
> -	req = &forget->req;
>  
> -	req->ih = (struct fuse_in_header){
> -		.opcode = FUSE_FORGET,
> -		.nodeid = link->forget_one.nodeid,
> -		.unique = unique,
> -		.len = sizeof(*req),
> -	};
> -	req->arg = (struct fuse_forget_in){
> -		.nlookup = link->forget_one.nlookup,
> -	};
> +	forget = kmalloc_obj(*forget, GFP_NOFS | __GFP_NOWARN);
> +	if (!forget) {
> +		spin_lock(&fsvq->lock);
> +		if (!fsvq->connected) {
> +			spin_unlock(&fsvq->lock);
> +			kfree(link);
> +			return;
> +		}
> +		link->next = fsvq->deferred_forgets;
> +		fsvq->deferred_forgets = link;

Inserting new forgets at the head of the list reverses the order 
compared to eviction; preserving the eviction order might be better.

Thanks,
Li Wang

