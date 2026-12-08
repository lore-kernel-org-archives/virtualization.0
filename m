Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717825;
	b=ySzCIS+nLj7xNSewADTXicNdE6+xAXpnw6+I0XeRvvWfi0pmJLqC5Ix0W56AjT18zjW7
	 79G9yq7OMxbTF29+X8e9EPx03e3JkhPiLMtUCkS4n2zrpC7a5idaucLrEQn6clLgmIQCE
	 afHQqAGYXezhwS3nL0JCT/WuEJ2KlIf0HNS5agd+bzBJ5FKGEtfkUUu2cNC20MWyG+WrW
	 I7sG2w3VUxH3rBtm6ggo88yVbzx3vcnmlvBAOJ3zFTRz7J55aZePQsQQiQj4ieTQLSEtn
	 91IG8A2+h7N0mEGp1RKn07JaUVvObwaIVNbSWz6YLq/kZ//omiSyBDrAJrPHmtyVoIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717825;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:Autocrypt:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=U11yy4y7UKGsy5e6DKc0blbJSVeSiwWhzR5KECwKbI8=;
	b=Sq+dpN+nGugF1CPzdm/iCENZydxbK20KfZcq/anqnCB7iwkHk3nVFXTuphSmkGDRRPtL
	 mHXSTaxsXa0Rz4juYUTBAYNTNhpuvOYUTpQSnDfFvo20KaS/5nUoaRK1WAABjTM5lKJtk
	 YcSLZyVxeJafN8jrRXM1YqVANxza1k/sYisjqT50Ww9tJQLqDDIRZW+8DO/8KxloZYI7y
	 YqgEubWB6bUSeh5Ctpx7cg/ovgj0CIN848oakIMkso5iJfvcREKeb1XHJrPPO8wZGFY+b
	 iqU4ea3lbtxZ9i8K08srMJKcI+dQA+VH3Y6BeUlrDaOQ13JOU8FnOivglMARPz7tDEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FmjQImG7;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0599606A32D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 08:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0599606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FmjQImG7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796717823;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=U11yy4y7UKGsy5e6DKc0blbJSVeSiwWhzR5KECwKbI8=;
	b=FmjQImG7So4o+cGiZSEYWmpGojJSk57Bt9WlxcJaxxCDcr9xRk4cvST4s1pJCSI8zUWOHe
	Mf/Hzmrnr2CV/UNOhhDirqBZZoFd3a0ePBx19apBWSAgRenqCQmGQsdX0Mw9Zkv3SGUFS5
	X3W4xLp54tS+ssqggyk7TkeUhFzPaZE=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-537-qPjmt5q6OaeYoxbmBMUpXA-1; Tue, 8 Dec 2026 08:17:01 +0000
X-MC-Unique: qPjmt5q6OaeYoxbmBMUpXA-1
X-Mimecast-MFC-AGG-ID: qPjmt5q6OaeYoxbmBMUpXA_1796717821
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-499ca65ae87so459773f8f.1
        for <virtualization@lists.linux.dev>; Tue, 08 Dec 2026 00:17:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796717820; x=1797322620;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U11yy4y7UKGsy5e6DKc0blbJSVeSiwWhzR5KECwKbI8=;
        b=gTBDbkKZoLrsZCPbQLYwMKXdOBZrjlaJ8s3/9SVGOIqC6Frkwk+/QyKzwEDhyF1S1q
         +e8wQUURaiI+QuZgMz/xH2DsruhnuWgyfpZMsIoZZFNF10+tUK1ivqeWU8Qi6d5Fnlb7
         u8qvewyM2VKvc2nF5qu68m6rjS1n2gR4cu+z7XifWAcEsSsaRh7uanS2ifEM6KcY7iqB
         9lzk4HtKjLA3eAHUoC26GIIqNcHgBXHXwtGsHpxzDnepBICSCBSxBpC8fsnh5T3aO0LD
         gyp4RZ8cMu1VdEQJTJVmqvtA+QpcoFjCHGNkztqjE7zlIYO8EU98+6wgPw4BL3xBH1wg
         PZbw==
X-Forwarded-Encrypted: i=1; AL+hErHMzKpc10TnW/QUTsbnQaM50vzA7pEXlsSPJjJpa+nbQD5VH7KlTS6ytknp9afYM8czFzIrta7vAvHoi8xxZA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHqHzm7hmkabQ8pzq6Yp2KzBcwZjYJRkYqbnKzztSe+XuhXX3v6
	P8PZWEobVY2n5n/WWdcy6+q+m8W5WRXuL1RYh1Fe8EANjZYIeIy/rZc57hSuzPgUN84kPlL4gon
	lxA3NpklW7+HvRwRU+E5O5FMxqmM4qCi8firPDKw595bxm3xz1ip0P+aapevZjRdZ0Hr9
X-Gm-Gg: AZFdTZcBQLgrsDFQxAygNED4lXz+Jeu5Hx4hJHqZM5NJdZiNw7H0tswaZpoPYr+Aw20
	LgGQHefrIotRDOeqzBvKtDuNsCdyVf1CrPrs7mO/UZEGRZKMDG7ZyIGizUGLqVH3MIJtZA61SO1
	xqw+vwSHRCjjvuvDunrKdUwjdAuN6vNgx7ekcoMkr6HSUDf2094vbnd5jCCxN6ciUZZIVbtUMVQ
	Qs5dXX6NZNkAiSkcQ+kKOVxfSw2a2FsXi5AoC3g0Jm8jDO3mu/UCbV9kmlD4DeWfVkRmfn6/7sM
	leBt0fi/HhEIjJuS/8+IULCKMM1gvdnB+xepJD5o/TiN+iDtjxfYLm6mbGVbJ0wVv7x10G7YZwE
	Yz4T7RQSfe5k3X60arJ8bezzNViajFvJHhsNLT++BkHvjcw==
X-Received: by 2002:a5d:5d8a:0:b0:4a8:f1a5:efbb with SMTP id ffacd0b85a97d-4dd7b48e538mr4322330f8f.12.1796717820534;
        Tue, 08 Dec 2026 00:17:00 -0800 (PST)
X-Received: by 2002:a5d:5d8a:0:b0:4a8:f1a5:efbb with SMTP id ffacd0b85a97d-4dd7b48e538mr4322292f8f.12.1796717820165;
        Tue, 08 Dec 2026 00:17:00 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.217])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb80sm30846984f8f.36.2026.12.08.00.16.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:16:59 -0800 (PST)
Message-ID: <b785eec8-1584-4956-b961-a0a8871ddff3@redhat.com>
Date: Tue, 8 Dec 2026 09:16:58 +0100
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
Subject: Re: [PATCH] drm/virtio: Restore objects after suspend-to-RAM, not
 only hibernation
To: sashiko-reviews@lists.linux.dev, "Kim, Dongwon" <dongwon.kim@intel.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 "Michael S. Tsirkin" <mst@redhat.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev,
 Eugenio Perez <eperezma@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Jiqian Chen <Jiqian.Chen@amd.com>
References: <20261207111654.524381-1-thuth@redhat.com>
 <sashiko-outbox-253916@kernel.org>
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <sashiko-outbox-253916@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: HAn90rgNn7_mjwDM0ecUbOVrT0R56Hn62vPYEByOOlQ_1796717821
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Am 07.12.26 um 12:37 schrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/virtio: S3 suspend permitted with virgl 3D and replays
>    HOST3D_GUEST blobs
> --
> 
> commit c44b36ae88aa13d904753376ea0dc716f0b3fb4d
> Author: Thomas Huth <thuth@redhat.com>
> 
> drm/virtio: Restore objects after suspend-to-RAM, not only hibernation
> 
> This commit removes vgdev->hibernated so virtgpu_freeze() and
> virtgpu_restore() always unreference and recreate objects on
> obj_restore_list across device resets, including suspend-to-RAM.  It
> reduces virtio_gpu_pm_notifier() to rejecting hibernation with virgl 3D.
> 
>> diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virtio/virtgpu_kms.c
>> index 1d4d3bf46a202..b113c7a0f524c 100644
>> --- a/drivers/gpu/drm/virtio/virtgpu_kms.c
>> +++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
>> @@ -145,19 +145,9 @@ static int virtio_gpu_pm_notifier(struct notifier_block *nb, unsigned long mode,
>>   						struct virtio_gpu_device,
>>   						pm_nb);
>>   
>> -	switch (mode) {
>> -	case PM_HIBERNATION_PREPARE:
>> -		if (vgdev->has_virgl_3d) {
>> -			DRM_ERROR("S4 not allowed when VIRGL is enabled\n");
>> -			return notifier_from_errno(-EPERM);
>> -		}
>> -
>> -		vgdev->hibernated = true;
>> -		break;
>> -
>> -	case PM_POST_HIBERNATION:
>> -		vgdev->hibernated = false;
>> -		break;
>> +	if (mode == PM_HIBERNATION_PREPARE && vgdev->has_virgl_3d) {
>> +		DRM_ERROR("S4 not allowed when VIRGL is enabled\n");
>> +		return notifier_from_errno(-EPERM);
>>   	}
>>   
>>   	return NOTIFY_DONE;
> 
> [Severity: High]
> Should virtio_gpu_pm_notifier() also reject PM_SUSPEND_PREPARE when
> vgdev->has_virgl_3d is set?
> 
> When S3 takes the virtgpu_freeze()/virtgpu_restore() reset path, the reset
> wipes host-side virgl 3D contexts and 3D resources that are never
> recreated.  With vgdev->hibernated removed, virtgpu_restore() now also runs
> virtio_gpu_object_restore_all() during S3 on virgl devices.
> 
> Because verify_blob() leaves params->virgl false for
> VIRTGPU_BLOB_MEM_HOST3D_GUEST blobs, virtio_gpu_object_create() puts them
> on obj_restore_list.  On S3 resume, virtio_gpu_object_restore_all() replays
> them against destroyed ctx_id and blob_id values, breaking 3D rendering.

I don't think that we always want to refuse PM_SUSPEND_PREPARE ... only in 
case PCI_PM_CTRL_NO_SOFT_RESET has not been set in the device's config space 
and virtgpu_freeze() will be called due to this missing bit.
So maybe it's best to return early in virtgpu_freeze() with an error to 
abort the suspend there if virgl is enabled? Something like:

static int virtgpu_freeze(struct virtio_device *vdev)
{
     ...
     if (vgdev->has_virgl_3d) {
         DRM_ERROR("suspend not supported with VIRGL when the device is 
reset\n");
         return -EPERM;
     }
     ...
}

What do you think?

Alternatively, I brainstormed with Claude AI, and it had another suggestion: 
Simply avoid putting the 3D objects on the restore list since these cannot 
be restored anyway:

diff a/drivers/gpu/drm/virtio/virtgpu_object.c 
b/drivers/gpu/drm/virtio/virtgpu_object.c
--- a/drivers/gpu/drm/virtio/virtgpu_object.c
+++ b/drivers/gpu/drm/virtio/virtgpu_object.c
@@ -270,8 +270,12 @@ int virtio_gpu_object_create(struct virtio_gpu_device 
*vgdev,
                 virtio_gpu_object_attach(vgdev, bo, ents, nents);
         }

-       if (!params->virgl) {
-               /* store non-virgl object with its param to the restore list */
+       /*
+        * Store non-virgl objects with their params to the restore list. 3D
+        * blobs belong to a host context and can't be recreated either.
+        */
+       if (!params->virgl &&
+           params->blob_mem != VIRTGPU_BLOB_MEM_HOST3D_GUEST) {
                 bo->params = *params;
                 virtio_gpu_add_object_to_restore_list(vgdev, bo);
         }

But I don't know the virtio-gpu stuff well enough to judge whether that's 
the better approach. Any suggestions?

  Thomas

