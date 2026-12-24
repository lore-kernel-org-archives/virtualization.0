Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093678;
	b=Zuu+gw+Xl8+vzWt4nIoKvFEba5jIrbOIi7HVzGG5gXTHKHu4MB9uJrhN+70KYJ9xpSsn
	 mLIsUCZR+6KDsuxhJ3JMpPsruS5/fANNDKc7k7lyLAa/I5DqfIPiTiNI5Nxy7zGjlOJ0f
	 B5ARfo1NfLy62H6Ky5pB06EihbT5m3JkQUqZLdX6kwMTIG8RRTPQimbPIFXGlmHzZmsh7
	 DeRpdDLuRG2dj1wBHrRqyYv/rWfvyjhKKIoMFXkCJVDs9FQ0KMmrSGqcu5KSsgcu0kvwg
	 VGsCDXdYbwwUqG4E72OCvFczaAhl6MC3a57erbWSIae1WU6PEwWB+X54ZZ/eIfn0LSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yuAnaTbwA9NkwzT4KAssNhxxnbOa4FDSTPHd4ii7R6I=;
	b=QxIBRi3i9XeZlzGB2tpypb/mMD8/3NdYTf8gZFX4HJSAoK/NaRZn9cvcvhr9O3vFVd6L
	 t0ATlc/DR/SMlb/FZmGz+dwEeI/v4fswFpyCx1T7n7pq/aRhrbvSq2jtOT0RVis4GJe0W
	 fripr3t9RlEhvzguZlSBAlk10BD0OcKaaFYkiWqH+4jTbU3I2PkrjCSz6l88PhRekLs/q
	 Paa63bAez4Ev80QthrowLf2vv1Y+j+tFt6XkiYwpMTw88pSoDlsfciPUFpzZholWYWnrW
	 q05WW6GsQKIlfQZTtQY42T4ITvdVhwR1EJBAxBx2bnAqWHTVyEM1UW+3si1on7mVHxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VBrVI27w;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EEA606A333
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53EEA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VBrVI27w
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c5c110dab9so1666754e87.0
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 22:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798093676; x=1798698476; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yuAnaTbwA9NkwzT4KAssNhxxnbOa4FDSTPHd4ii7R6I=;
        b=VBrVI27wORHKS/SUgFkJlJHMm9A4z3u7j/xVUcTrIFwRuQZBB6FByd77ILYO+j2ajI
         ylgvYiqqUXl7sSLy7ygzGFLukIiebQ3uFXNbE0QfVSQQKeVFb3R3sG6TvYgGoW2T9+vr
         CSQIFXEdc15GRdkHFhRHcOD/VqvPy9wPi7H9d/3vau/r95HuVOfrQlDPXjfueIa8uANf
         4swEw4eW03WeBE9qHzajSegqqvxfFEmChuoygH4+5oxYYkBce2CTUDIHCP5kszIYV/Uh
         3Mjl7bFVvQ3uwlsgySB7PZCNdm+nK5U+SSBj4rIyq35AlE6K/ForRfZz//xECeZswSgc
         j3SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798093676; x=1798698476;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yuAnaTbwA9NkwzT4KAssNhxxnbOa4FDSTPHd4ii7R6I=;
        b=j3Qfl6XFbfCYXZqXfmxD2F6ZuoqDp2cP3zSthA97vIB+5SI86IqQCd73gZapGWmeQy
         32bEEcxaydHBdVbz1zzNBaLVhkIfTMUubCfbwYrjGGHOsM5n0FLFaQc0YwCOGt7zhf4n
         VSSTNOB3jjvkDSGqfO90ah0hRiI/JpQHgIK+OwDCFbxEp8IrjqIdCL/zreO8HffJxzse
         hGs0lhM5fLq63SKWDIo0gK/AewSDUv0FsZkmGqfKq5PhJbuoYCHf9qrqLciN/fXBWLjn
         OkRmy8hnWuTl3aIQcJBK9xHaqozs/N0I9iCLi9d25ss1RkyBHNlHeZP9e5s9cgjBEW1p
         +Gfg==
X-Forwarded-Encrypted: i=1; AL+hErHahb9Sct9mIPhUgn8AMG435muVHxUuzv2PJqolFEjEQcKrdllfgdrSdc40a8p75XU6TiGfR2aqXLh53ZDPKw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG7Qht3CB04tgXRJkyMIqIpwJaTN1DqFzodl1Udst589fS82i2+
	F9MzMDhvtKSlznwaLOThe1ip7TsiGZaysYSUqr3gdThhNcoOg7Z5+Z9P
X-Gm-Gg: AZFdTZf14GkUlSGuSaxthOHvrUWVrpU3cgp8m0s4L7fIqnXp3CB9xVybjxNULX9jTeH
	ncYNA48rnbXDFxsnUguPJIfFwnJIWGVbKGTOKG1iyJCox4m82yUFjTKtNRFuIww08ZPqOHqQ0c3
	ghJldKNpkl+vxtc429F/aXz7R/GonDHDea2ROhvSS2Cl6Bfc5/HmeFOeXOK8OLqgEWRcje+dZzk
	lE7EFOth5YNcuSxBUOygNBGVhuHqveb4pBUtl3ch17iBYSmitJpL9l6HdPfEvZTX1hVYtU7Kju4
	GrToAvkiNo4KRwqJ0jHmDYL40ng2vCUdkH9BTvTRJjpGXeExKGcL35s3wxYfEHylgSrhq9jYyL1
	ioI9o3cuDcYkbTQXVZ7dPsjGeg0YIT5sGsyc4p6COKG9ReVB8UXPhfi9nHQj2tbqX3y1sg7ev/O
	gYV3ABT/AIUrgRFawBSJBjDcTLoJB5Uv6Emj9PRX8PPmERiRXpo6sKCXTt222D33lifWlu3NxYK
	/rkm0L3Q4QfpOfB0ApagsJKoePJzoxVryN3/XB0nybDJBIDU7BV56hmI87FEF2L9Gu1yh+zSBz4
	meGp9pCdcKjHZiwqjiiF3dl85b37bJLXVzeBCsXdok2ytmyR594HTTyvAq8QICQ/529V1+QpDWi
	7vXOfblMmCvUBPM6HwLW+LQzbyCCScn2dut86P1IgY3Eo8z+x3Qttd1ga
X-Received: by 2002:a05:6512:b94:b0:5c5:85b8:2df5 with SMTP id 2adb3069b0e04-5c5a3ae5a9bmr2004815e87.1.1798093676089;
        Wed, 23 Dec 2026 22:27:56 -0800 (PST)
Received: from pc ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c583a91aa7sm2762887e87.0.2026.12.23.22.27.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:27:54 -0800 (PST)
Date: Thu, 24 Dec 2026 08:27:52 +0200
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: Quynh Anh <quynhanhhh75@gmail.com>
Cc: netdev@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org, mst@redhat.com, jasowang@redhat.com, xuanzhuo@linux.alibaba.com, 
	eperezma@redhat.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, gregkh@linuxfoundation.org
Subject: Re: [PATCH net 2/2] virtio_net: whitelist the vq index in
 device-stats reply records
Message-ID: <fwcxf7kmfy4fwb74thn2uhdhw4dnyzx5ashn2kbtdulc4cqwtd@qewkccbmqf45>
References: <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
 <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>

On 24 Dec 08:42, Quynh Anh wrote:
> hdr->vq_index of a device-stats reply record is not checked against the
> vqs the driver asked statistics for. vq_type() maps every even qid to an
> RX queue and every odd qid to a TX queue without any bound by
> curr_queue_pairs, and virtnet_fill_stats() then uses qid / 2 as the
> queue slot in the output buffer:
> 
> 	offset += num_cq + num_rx * vi->curr_queue_pairs +
> 		  num_tx * (qid / 2);
> 	...
> 	ctx->data[offset + i] = le64_to_cpu(*v);
> 
> The output buffer is sized from the requested statistics
> (get_sset_count()), so a backend returning a record with a large
> vq_index makes the driver write 64-bit values read back from the reply
> far past the end of the ethtool stats buffer. With all device stat
> classes negotiated and curr_queue_pairs = 2, the first write lands up
> to ~3.0 MB beyond a 568-byte allocation; both the offset (vq_index up
> to 0xffff) and the value are fully device-controlled. An unprivileged
> guest user triggers it with "ethtool -S".
> 
> Only accept records for vqs the driver actually requested: 0 ..
> 2 * curr_queue_pairs - 1, plus the control vq (max_queue_pairs * 2)
> when control-queue statistics were requested. Records for anything else
> end the parse, the same way a malformed record is handled by the
> previous patch.
> 
> Cc: stable@vger.kernel.org
> Fixes: 941168f8b40e ("virtio_net: support device stats")
> Signed-off-by: Quynh Anh <quynhanhhh75@gmail.com>
> ---
>  drivers/net/virtio_net.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index b2bf34a..9692950 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -5068,6 +5068,20 @@ static int __virtnet_get_hw_stats(struct virtnet_info *vi,
>  			break;
>  
>  		qid = le16_to_cpu(hdr->vq_index);
> +
> +		/* Ignore records for vqs we did not ask statistics for.
> +		 * vq_type() maps every even qid to an RX queue and every odd
> +		 * qid to a TX queue without any bound by curr_queue_pairs,
> +		 * and virtnet_fill_stats() uses qid / 2 as the queue slot, so
> +		 * an unvalidated vq_index writes device-controlled values past
> +		 * the end of the output buffer, which is sized from the
> +		 * requested statistics.
> +		 */
> +		if (qid >= vi->curr_queue_pairs * 2 &&
> +		    !(ctx->bitmap[VIRTNET_Q_TYPE_CQ] &&
> +		      qid == vi->max_queue_pairs * 2))
> +			break;
> +
>  		virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
>  	}
>  
> -- 

This series seems to conflict with 
https://lore.kernel.org/netdev/20261116092445.3391334-5-lian@is.s.u-tokyo.ac.jp/,
Could you check whether the issues addressed in your series are 
already covered by that series?

About the patch itself - the comments in both patches could be 
significantly shortened. Much of the explanation is already covered 
by the commit message.

Per documentation (https://docs.kernel.org/process/maintainer-tip.html):
  "Instead, comments should explain the non-obvious details and document
  constraints"

Best regards,
Janis
