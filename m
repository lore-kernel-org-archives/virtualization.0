Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868990;
	b=K0sVo66s9rzNlp2/qBDonBYdaRBG1bvm1yBgXnSEkmOooUXYxGRjyPvpC5PHp9LlE72M
	 7KbRW07pZRAV8gRqGvRbm9ydbTTqlpkkyVgKEew0hyIx1RjFWKiMiuJTt6sokD//TEKrY
	 0VOLdOnxGtKj5aiDOFY+/DAINge/2rn5F7v3++FWaVmWRR6g9lMvtX9aLGEmhcCN03OIE
	 mYx7ETwBacN7FMh9RwLF6d2BfYUOKWxdJZRB4ZF91JltKo+xpoZKqYZf0XP+JgA5yPl8e
	 9A1Ki0hN4NOqPn0DITDLvVosHr4Xl9sIJPUw65tMNmIdhluXqc0dI9oSV/n9GIq2g5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868990;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=fuWK+6Tbm97Nqh/2NSWX3U4ZCnN8B4uceugbjG9qd+Y=;
	b=SZ3X/b9tT/VhhljBaqSqANuN8IW0AVRsfehFVsN3quVxXBmWQQrv+nR+PTNBggtbzVuF
	 sr1bJ4/NJz/Xq1nmlgf7Dl8rcYl8fir5m7FmQjXT8MLieAfB5PlIPPPghNGp+qW3/jFPF
	 kbjqQVjlAz8mWueB5YoH+wT/ky+HMqDj9a2mTcFwMdYQisuKRYJwwFZlBRVBMndbI2e8U
	 mJQbbnA6tYgd/DHXUrdwRDr30edrnkXfG8R0xCzJeabNqscdhshboA704VQtjrx0xRsIU
	 x4Q7a7y903/n4nNdDSrs5MxtMtDedzKsIBZOcA7h1syDtV/Hm5fPzw1jiYeAFRtE0Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OsxttRrs;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB1C606A31A
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 16:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB1C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OsxttRrs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797868989;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fuWK+6Tbm97Nqh/2NSWX3U4ZCnN8B4uceugbjG9qd+Y=;
	b=OsxttRrsf1z8I3sd3tD7TdUmp64bv++T6aFcmK7KGoYr9zngmKMG8r22hcvVWIsFipNTtj
	aDYinbVNb99DzIRkrJMcqFALvCw44/c3fyNDKOFWAvHfhuyVWGoUoUUwc4fPpKfzg6tij+
	9G29ZOBrmXGMoRgp0s0wnCsLabCbCec=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-618-_-EdVX7fN2WRImMh7tDLSQ-1; Mon, 21 Dec 2026 16:03:07 +0000
X-MC-Unique: _-EdVX7fN2WRImMh7tDLSQ-1
X-Mimecast-MFC-AGG-ID: _-EdVX7fN2WRImMh7tDLSQ_1797868986
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso29224855e9.3
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 08:03:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868986; x=1798473786;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fuWK+6Tbm97Nqh/2NSWX3U4ZCnN8B4uceugbjG9qd+Y=;
        b=u4WpUc5TLu5cVgRufVnhwKmHLEQGTPnxDMfhi5AdsvhhI0COsnesqpCzvM+IiKQoLe
         RwcI7J2o3AEGXZGDtjjfVioMIhzjH3+wJNYfi1ZGmrxFdW8ulILEe/W5iXk/P4LgBUEk
         5zmQVeMYXLAdSq/ejIhLLyiv//rcWH+znHzOto9UHQhSo/QT53EnPvBrmVehKobF9kbx
         4VxEa9jqZA9Ut+IwZhrsAyXG/LzH5ppXCdfxpekkTFJnKZTOtIpxzcQGBQaP6fOa9ZOH
         UjllVDT0l2a5N95hyeWkHjc5ZcYwvtBiSK5k8+JJyC0MdSRhu5Dgfz8h3ImR6q/SEV+9
         EDnw==
X-Forwarded-Encrypted: i=1; AL+hErEsu9wJxKCAiHDkXxEdpSlKaJvW8IrdQbj+58QEvfpeC0UvfnOA34+NgbQEnCsDN8EZ2sycqzYEH0LDxpFyxA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEUMRkqVXD8ZQJUDhttGNjyZhJwc4vnci1x/zRfNgKQga73MBdK
	I7HBvq19P1xCiCWq4oLkti2fyC687eb86m0ecHAcj/87yRcjCl4YqDm58JSijXoYlSwV7oeCNmq
	wPTA5uQJxXKnoc8FVKPcuYawqfLz2c7rjajPDOdsbtYyaJnX0c/rzqEnM2K9m1178UIvq
X-Gm-Gg: AZFdTZfd68GKCt5snuWpj++OH+86p2+It4vCRWlNNqOQYmQ/0eT0auPzQmb3L9gH+zQ
	tntTMNEGPdJqOjuBQnZBs8mNURUTanEniMrekQGvjNKARpsWQ2tyNZjx7gytohLCpBsBiG+THz2
	/75ZaL+egLNyoOyjEg/EOT2AlRuyCwwnaJVLJf+qD1xp2RLMWx1C2pPr0V1rtDahaxwYR7Sg4Pd
	a8CGYpt/XKw5D6Jpi2fxh3I4WC+yKcTEUqxYy/eLG/zMIOc+YxWcNLqZ+5Kkzb1crI5TLtTBT24
	JxRcveg0+pHKqPKXhtFK0GkfUuM5dPkEx7pyV6eZqjUDuUf+pw9GGoMqmJAT/iBDfCruhTepM8z
	d9p9puJcEyK/Qz9TwbVaIAMY04f20wuWIHTgxtFLDWygMQTTPcBHH8Q==
X-Received: by 2002:a05:600c:4e52:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdb28ccf43mr125111215e9.30.1797868985924;
        Mon, 21 Dec 2026 08:03:05 -0800 (PST)
X-Received: by 2002:a05:600c:4e52:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdb28ccf43mr125110465e9.30.1797868985237;
        Mon, 21 Dec 2026 08:03:05 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e033bsm17839468f8f.36.2026.12.21.08.03.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:03:04 -0800 (PST)
Date: Mon, 21 Dec 2026 11:03:01 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: James Widner <jameswidner2@gmail.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Yishai Hadas <yishaih@nvidia.com>,
	Alex Williamson <alex@shazbot.org>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>, virtualization@lists.linux.dev,
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] vfio/virtio: Clear device state buffers before DMA
Message-ID: <20261221105824-mutt-send-email-mst@kernel.org>
References: <CANY+HFeWL9NCaXnUeic9xu3BcTfqp4OfKhWXOcBznkdEgVXRNg@mail.gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CANY+HFeWL9NCaXnUeic9xu3BcTfqp4OfKhWXOcBznkdEgVXRNg@mail.gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: S0kUAji4vQnbAQ9bt1-cAnhFd7DJdshmPD9i3GJ7dCk_1797868986
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 10:51:39AM -0500, James Widner wrote:
> The device reports the length of a DEV_PARTS_GET result. It can report
> bytes that it did not write. The VFIO migration save file can then
> return old page data or data from an earlier PRE_COPY result.

So what? Sashiko seems to say uninited data leaks to userspace?
But I simply do not get it. If the device is lying to you about
how much it wrote then what are you going to do about it?

> Clear each new buffer before the command. Clear a reused buffer after
> a complete read. After each clear, map and unmap the buffer for
> DMA_TO_DEVICE. This step puts the zeros in memory before a
> DMA_FROM_DEVICE map can discard dirty CPU cache lines. Yield between
> pages. Free final buffers after the read because they cannot be reused.
> 
> The submitted scatterlist can be larger than the size in the metadata.
> Accept a result if it fits the submitted scatterlist. This lets a VF
> grow its state during PRE_COPY. Keep the pointer to the marked last
> entry while the driver counts the scatterlist capacity.



Can we get a summary with motivation in cover lettter and commit
logs and not blind repetition of what the code does?


> The Sashiko review identified the old page data.

Battle of the bots.

> I built an x86_64
> kernel and tested the VFIO save file in a QEMU/KVM guest. Five cases
> passed. A device result that exceeded the submitted buffer returned
> EIO. When the device wrote 16 bytes and reported 6000 bytes, the
> remaining 5984 bytes were zero. I did not test physical virtio hardware
> or a noncoherent system.

So what?

> Link: https://lore.kernel.org/all/178835473723.3394541.8002424749068111766@kernel.org/
> Fixes: 0bbc82e4ec79 ("vfio/virtio: Add support for the basic live
> migration functionality")
> Cc: stable@vger.kernel.org # 6.13+
> Signed-off-by: James Widner <jameswidner2@gmail.com>
> 
> ---
> Changes in v2:
> - Clear new and reused buffers before the device writes a result.
> - Sync zeros for DMA and yield between cleared pages.
> - Free final buffers after the read.
> - Accept results that fit the submitted scatterlist.
> - Keep the marked last entry for the end-mark restore.
> ---
>  drivers/vfio/pci/virtio/migrate.c | 57 ++++++++++++++++++++++++++++---
>  1 file changed, 53 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/vfio/pci/virtio/migrate.c
> b/drivers/vfio/pci/virtio/migrate.c
> index 5e47f3495..cbe44df73 100644
> --- a/drivers/vfio/pci/virtio/migrate.c
> +++ b/drivers/vfio/pci/virtio/migrate.c
> @@ -4,6 +4,8 @@
>   */
> 
>  #include <linux/device.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/highmem.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
>  #include <linux/pci.h>
> @@ -140,8 +142,33 @@ virtiovf_alloc_data_buffer(struct
> virtiovf_migration_file *migf, size_t length)
>         return ERR_PTR(ret);
>  }
> 
> +/* Keep unwritten result bytes zero even after DMA_FROM_DEVICE
> invalidates caches. */
> +static int virtiovf_clear_data_buffer(struct virtiovf_data_buffer *buf)
> +{
> +       struct pci_dev *pf = pci_physfn(buf->migf->virtvdev->core_device.pdev);
> +       struct sg_page_iter sg_iter;
> +       int ret;
> +
> +       for_each_sgtable_page(&buf->table.sgt, &sg_iter, 0) {
> +               clear_highpage(sg_page_iter_page(&sg_iter));
> +               cond_resched();
> +       }
> +
> +       /* A later DMA_FROM_DEVICE map may discard dirty CPU cache lines. */
> +       ret = dma_map_sgtable(&pf->dev, &buf->table.sgt, DMA_TO_DEVICE, 0);
> +       if (ret)
> +               return ret;
> +       dma_unmap_sgtable(&pf->dev, &buf->table.sgt, DMA_TO_DEVICE, 0);
> +       return 0;
> +}
> +
>  static void virtiovf_put_data_buffer(struct virtiovf_data_buffer *buf)
>  {
> +       if (virtiovf_clear_data_buffer(buf)) {
> +               virtiovf_free_data_buffer(buf);
> +               return;
> +       }
> +
>         guard(mutex)(&buf->migf->list_lock);
>         list_add_tail(&buf->buf_elm, &buf->migf->avail_list);
>  }
> @@ -185,6 +212,14 @@ virtiovf_get_data_buffer(struct
> virtiovf_migration_file *migf, size_t length)
>         }
>         mutex_unlock(&migf->list_lock);
>         buf = virtiovf_alloc_data_buffer(migf, length);
> +       if (!IS_ERR(buf)) {
> +               int ret = virtiovf_clear_data_buffer(buf);
> +
> +               if (ret) {
> +                       virtiovf_free_data_buffer(buf);
> +                       buf = ERR_PTR(ret);
> +               }
> +       }
> 
>  found:
>         while ((temp_buf = list_first_entry_or_null(&free_list,
> @@ -363,9 +398,12 @@ static ssize_t virtiovf_buf_read(struct
> virtiovf_data_buffer *vhca_buf,
>         }
> 
>         if (*pos >= vhca_buf->start_pos + vhca_buf->length) {
> -               guard(mutex)(&vhca_buf->migf->list_lock);
> -               list_del_init(&vhca_buf->buf_elm);
> -               list_add_tail(&vhca_buf->buf_elm, &vhca_buf->migf->avail_list);
> +               scoped_guard(mutex, &vhca_buf->migf->list_lock)
> +                       list_del_init(&vhca_buf->buf_elm);
> +               if (vhca_buf->migf->state == VIRTIOVF_MIGF_STATE_COMPLETE)
> +                       virtiovf_free_data_buffer(vhca_buf);
> +               else
> +                       virtiovf_put_data_buffer(vhca_buf);
>         }
> 
>         return done;
> @@ -545,7 +583,9 @@ virtiovf_read_device_context_chunk(struct
> virtiovf_migration_file *migf,
>         struct virtiovf_data_buffer *header_buf;
>         struct virtiovf_data_buffer *buf;
>         bool unmark_end = false;
> +       struct scatterlist *last_sg;
>         struct scatterlist *sg;
> +       u64 capacity = 0;
>         unsigned int i;
>         u32 res_size;
>         int nent;
> @@ -568,22 +608,31 @@ virtiovf_read_device_context_chunk(struct
> virtiovf_migration_file *migf,
>          */
>         for_each_sg(buf->table.sgt.sgl, sg, nent - 1, i)
>                 ;
> +       last_sg = sg;
> 
>         if (!sg_is_last(sg)) {
>                 unmark_end = true;
>                 sg_mark_end(sg);
>         }
> 
> +       for_each_sg(buf->table.sgt.sgl, sg, nent, i)
> +               capacity += sg->length;
> +
>         ret = virtio_pci_admin_dev_parts_get(migf->virtvdev->core_device.pdev,
>                                              VIRTIO_RESOURCE_OBJ_DEV_PARTS,
>                                              migf->obj_id,
> 
> VIRTIO_ADMIN_CMD_DEV_PARTS_GET_TYPE_ALL,
>                                              buf->table.sgt.sgl, &res_size);
> +
>         /* Restore the original SG mark end */
>         if (unmark_end)
> -               sg_unmark_end(sg);
> +               sg_unmark_end(last_sg);
>         if (ret)
>                 goto out;
> +       if (res_size > capacity) {
> +               ret = -EIO;
> +               goto out;
> +       }
> 
>         buf->length = res_size;
>         header_buf = virtiovf_get_data_buffer(migf,
> --
> 2.43.0
