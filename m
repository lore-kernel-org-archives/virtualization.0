Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797868313;
	b=XDeNe+3N5acEMppb3DyNHAXD4xX06H2eyeUhQdnuzyqaucpyf2/D3GYI0ss0F7E1g2U+
	 I5EJkkzj6mjSlbxDee6NVTRa+fcdmbQdoiiuzH+pzxqB27t4gY+XLgn8qW5uIuqRQKKVv
	 2KlZlaNY1gNZmSEZCkcCty9+rGbWYynDFM2eKqsh31tDS+RyDBtk5O4vpkB3ZrkH72tGO
	 RC9tHyij5fr+JHkELf8zNCsY5ctDmSPutri3pfmYujUDFFOp9yo7J1s2+9V8vOahPPj6I
	 mlZyaKBE3b1HElprufAkqrd8DFiPMl2M2LBFYzpKPqUyxBIgSf9WRjOCcSAvab62njg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2geYORg6nGALsq/e75/s39MaIN7fPxnDNExy23+sFAg=;
	b=2eIseu/vTNI9jkNVMc0CXI2WMTBWXhWdzs4JVurK14n60hv6gVWt+sOKVFieph4f3jxE
	 YNRHvMWmmYZQrWzdZITPaP/n2noJtwRHlv/APG+6jevKJH+SWjF603y/+VW1wcq08Ljo6
	 Q/+a8CTdb/0Ev6vthoBzg88K1AddoE3F3H8pVlKot8EVCX2R7Z0pcKucMQGH/2RJbZatj
	 MpeERhTqXsnNqXpTAHsQNcii2iCAxyJBFA1FcN+nIlhWNLPRUic8e2fuhN/nUrcOUhzbc
	 12fa8B4d4YUqPSqfHdQHg3W5tVxHoRjTYi78rDANmw/eUhyWKMbX3e2JbTHVvrlRrfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WBWFRLSP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF863606A682
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 15:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF863606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WBWFRLSP
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ace304021eso45416591fa.2
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 07:51:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797868311; cv=none;
        d=google.com; s=arc-20260327;
        b=Jg8W/jQ21/vFoquXqb03oRAHt0uDcuxl/PV6ej8mi1ihXHTt0Kd/WIFxR+FieJEJyf
         4W5YeoSL9RyTK5BQ93w96qypH58EIEA8oiGpAyNi3p47LjS2mXksFUorheQkbLWqqdEb
         viaBETVZU+dKArYIFlGQCRyIX1yulpg0EX1YHAf9pOB4JP4OHdxpReWGMsXA+7kU3qXF
         wO4va06zS+YsSqqsUxlJeqM8trDaLxAGZVutZSYV3HSgyqPqUlqFpmI68THS037JX/IK
         z/HTqN1Hv9R8qkxADeP/sKVNUvkMh2zLL8OO0y+h5yDkqrdajnJUcOqxnFCvwRbvVMkq
         m5AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=2geYORg6nGALsq/e75/s39MaIN7fPxnDNExy23+sFAg=;
        fh=NshqM+q8O7e+iC3GN6k95bfhJYJ/txt4UHeHqNXRDUM=;
        b=REZgAsQ0Pe3at3HyZ3STVw5qIFBHXLZJ3XgfRsvGW3fGqZkbID46likzT9M6MVk3iH
         5+TuQMrIVuUrrj57e7RCwS/F3VcXyUeCxerXvlzY/kFXbFLmqA3NDvzcb+9fVMnt3+X9
         s1dsqKOc24aSh/iwRicwaUdLxGhVMAoEH1aEKzfGTNXRqcrlcC3Pj1OgRgi0/i+d7hid
         xUTYGsXhgFL6B/cvVYT+K6UB98nPTtieyz2Qxkfb69WAxgT8WTKnh1EXzYxUO5Rr0VGP
         E3LGnLnB3Wtbj7c6csp/tpnsQjhC+zF7uQHi2+ZgpZmb+xOnl6T8aq5KiWiQBMflzZVQ
         FXzg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868311; x=1798473111; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2geYORg6nGALsq/e75/s39MaIN7fPxnDNExy23+sFAg=;
        b=WBWFRLSPfuqh7RITjj+OyFhw7xaYKjGPh2DS3McQ7BK66eHse3tYukSOtEEY8EMcf8
         jxMZ1jzQldcgwWlFY6ohz+znQmPgsVYrEznPFWSahVbZ33IVupU4r4UiAgzrh47zRwAL
         J/MueAmICW2O4O3Dmfp79zt4ttyQ9PmU2OfdpAtGNoWHMc4mta5ZnueR56iEwgEAa2M+
         j4K7fagOEAU1t/CMnJUFABP8ImD5iDzhMP4e6EX4GRmnGzKeNT92FRVCcagN9YwTlSsW
         /I8cpZTD0daolJNIyiQ7uqy2z60MQhqJB+NxVfKtnaRAgiQ2TOl39bXF81zjvugf/AWb
         4Vkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868311; x=1798473111;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2geYORg6nGALsq/e75/s39MaIN7fPxnDNExy23+sFAg=;
        b=FiSUkUscZgdA9bMOu78i63sLKe9LWS1SjdkEnX2JoVD+blXojZIbagIbyqSYp7Jb/g
         MfXpU1pvLIiMjcFjEXr0zlhjYuPRC17Gk3tN+3hxmxGKnPklbyFS1H671CUTocF77tas
         mD9JHITpLjNZTWo/ISDQpPYcqhUqBvgaZW/nHHmLnATTbbMZWEbecF+dUSbo/qY+7Wq9
         UcPvTxtMj9Pqnpoa6RUUIAuKpUUTPnr/d5NgtZTnqsyE0pBT6EbEJHah+cXve7XjnPZD
         vtmXACSsHXVrGsWV1IBS/iX+t7SFYrEOjsc0m4pkF7B2b15qCKSzfSkq+e/CHq4RB7UX
         ysBw==
X-Forwarded-Encrypted: i=1; AL+hErGcIHDf949Uiaf7ZYDiIr1Pkhtgf9Asx7IB/uqE9Uywdp9HXxZuGfsf/L7XLyzOIV/crptx/5ZausmNLjY1rA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHwzb1TP5/wVwaIXjABI5Sxx3Sk5tbUN5KYAHOnikmFqGjXEmIz
	OdfkSIDBwLEr0wO/1Zy6OMg5fJ7H2TN7dinl1AP33cKmL9MJwbVDmBhx+cjDCdt7lWmXoks2QXR
	eduLZ8SWgUD+aR26brArKyMgOVFS33zHPC2mN
X-Gm-Gg: AZFdTZe8H8S4Z/gF5ALIuSfdpKodAhrrSnyM/vcB2ZRGN4xXdbiLnOliWqvVDSK0KzJ
	b5QLRcans3MWJg+JeqFp1q0KIRftAO1G4dC5N+fxrwE4Swa+WqBvYVTQ+6fAvCbCpi6myPYwSxM
	uCuMLiZ2ZZinLDvcvdv4ORQV40mJ7/x3cYLb91NZ+ADMhS++PDYnykecZ+3ONWWuParv8zP2Ln8
	ov3p114JLxlRDBe10+IhWisTwT0gcG86liXtCwKn/jY3RtmDIAxWlUrBNefqw3ZsNXCRQ6GG2Zl
	jOEwv+p/nLeC6EFsLR53H6DK9BCNbaxE0/mUp1NjOBH3X7DmL++tFrAzmhVcyi57SPuEoB5yQXR
	VkMtRudW3ktndJ5oIqm0qnAC7oawD3BIdq7gEGn8RaHwthKQyFsiUrXTPtg6jothB3xnZu80ExX
	4GMo1rCn1YzGUIVw==
X-Received: by 2002:a05:651c:2128:b0:3b0:3707:1035 with SMTP id
 38308e7fff4ca-3be735d383cmr17085881fa.19.1797868310675; Mon, 21 Dec 2026
 07:51:50 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: James Widner <jameswidner2@gmail.com>
Date: Mon, 21 Dec 2026 10:51:39 -0500
X-Gm-Features: Aa3M54pyuPELdKFtSBSKB7mjlKxSMFnXQfn1haE0RhXE-HykFMttE_A8RwLyGOk
Message-ID: <CANY+HFeWL9NCaXnUeic9xu3BcTfqp4OfKhWXOcBznkdEgVXRNg@mail.gmail.com>
Subject: [PATCH v2 2/2] vfio/virtio: Clear device state buffers before DMA
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Yishai Hadas <yishaih@nvidia.com>, Alex Williamson <alex@shazbot.org>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Shameer Kolothum <skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The device reports the length of a DEV_PARTS_GET result. It can report
bytes that it did not write. The VFIO migration save file can then
return old page data or data from an earlier PRE_COPY result.

Clear each new buffer before the command. Clear a reused buffer after
a complete read. After each clear, map and unmap the buffer for
DMA_TO_DEVICE. This step puts the zeros in memory before a
DMA_FROM_DEVICE map can discard dirty CPU cache lines. Yield between
pages. Free final buffers after the read because they cannot be reused.

The submitted scatterlist can be larger than the size in the metadata.
Accept a result if it fits the submitted scatterlist. This lets a VF
grow its state during PRE_COPY. Keep the pointer to the marked last
entry while the driver counts the scatterlist capacity.

The Sashiko review identified the old page data. I built an x86_64
kernel and tested the VFIO save file in a QEMU/KVM guest. Five cases
passed. A device result that exceeded the submitted buffer returned
EIO. When the device wrote 16 bytes and reported 6000 bytes, the
remaining 5984 bytes were zero. I did not test physical virtio hardware
or a noncoherent system.

Link: https://lore.kernel.org/all/178835473723.3394541.8002424749068111766@kernel.org/
Fixes: 0bbc82e4ec79 ("vfio/virtio: Add support for the basic live
migration functionality")
Cc: stable@vger.kernel.org # 6.13+
Signed-off-by: James Widner <jameswidner2@gmail.com>

---
Changes in v2:
- Clear new and reused buffers before the device writes a result.
- Sync zeros for DMA and yield between cleared pages.
- Free final buffers after the read.
- Accept results that fit the submitted scatterlist.
- Keep the marked last entry for the end-mark restore.
---
 drivers/vfio/pci/virtio/migrate.c | 57 ++++++++++++++++++++++++++++---
 1 file changed, 53 insertions(+), 4 deletions(-)

diff --git a/drivers/vfio/pci/virtio/migrate.c
b/drivers/vfio/pci/virtio/migrate.c
index 5e47f3495..cbe44df73 100644
--- a/drivers/vfio/pci/virtio/migrate.c
+++ b/drivers/vfio/pci/virtio/migrate.c
@@ -4,6 +4,8 @@
  */

 #include <linux/device.h>
+#include <linux/dma-mapping.h>
+#include <linux/highmem.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/pci.h>
@@ -140,8 +142,33 @@ virtiovf_alloc_data_buffer(struct
virtiovf_migration_file *migf, size_t length)
        return ERR_PTR(ret);
 }

+/* Keep unwritten result bytes zero even after DMA_FROM_DEVICE
invalidates caches. */
+static int virtiovf_clear_data_buffer(struct virtiovf_data_buffer *buf)
+{
+       struct pci_dev *pf = pci_physfn(buf->migf->virtvdev->core_device.pdev);
+       struct sg_page_iter sg_iter;
+       int ret;
+
+       for_each_sgtable_page(&buf->table.sgt, &sg_iter, 0) {
+               clear_highpage(sg_page_iter_page(&sg_iter));
+               cond_resched();
+       }
+
+       /* A later DMA_FROM_DEVICE map may discard dirty CPU cache lines. */
+       ret = dma_map_sgtable(&pf->dev, &buf->table.sgt, DMA_TO_DEVICE, 0);
+       if (ret)
+               return ret;
+       dma_unmap_sgtable(&pf->dev, &buf->table.sgt, DMA_TO_DEVICE, 0);
+       return 0;
+}
+
 static void virtiovf_put_data_buffer(struct virtiovf_data_buffer *buf)
 {
+       if (virtiovf_clear_data_buffer(buf)) {
+               virtiovf_free_data_buffer(buf);
+               return;
+       }
+
        guard(mutex)(&buf->migf->list_lock);
        list_add_tail(&buf->buf_elm, &buf->migf->avail_list);
 }
@@ -185,6 +212,14 @@ virtiovf_get_data_buffer(struct
virtiovf_migration_file *migf, size_t length)
        }
        mutex_unlock(&migf->list_lock);
        buf = virtiovf_alloc_data_buffer(migf, length);
+       if (!IS_ERR(buf)) {
+               int ret = virtiovf_clear_data_buffer(buf);
+
+               if (ret) {
+                       virtiovf_free_data_buffer(buf);
+                       buf = ERR_PTR(ret);
+               }
+       }

 found:
        while ((temp_buf = list_first_entry_or_null(&free_list,
@@ -363,9 +398,12 @@ static ssize_t virtiovf_buf_read(struct
virtiovf_data_buffer *vhca_buf,
        }

        if (*pos >= vhca_buf->start_pos + vhca_buf->length) {
-               guard(mutex)(&vhca_buf->migf->list_lock);
-               list_del_init(&vhca_buf->buf_elm);
-               list_add_tail(&vhca_buf->buf_elm, &vhca_buf->migf->avail_list);
+               scoped_guard(mutex, &vhca_buf->migf->list_lock)
+                       list_del_init(&vhca_buf->buf_elm);
+               if (vhca_buf->migf->state == VIRTIOVF_MIGF_STATE_COMPLETE)
+                       virtiovf_free_data_buffer(vhca_buf);
+               else
+                       virtiovf_put_data_buffer(vhca_buf);
        }

        return done;
@@ -545,7 +583,9 @@ virtiovf_read_device_context_chunk(struct
virtiovf_migration_file *migf,
        struct virtiovf_data_buffer *header_buf;
        struct virtiovf_data_buffer *buf;
        bool unmark_end = false;
+       struct scatterlist *last_sg;
        struct scatterlist *sg;
+       u64 capacity = 0;
        unsigned int i;
        u32 res_size;
        int nent;
@@ -568,22 +608,31 @@ virtiovf_read_device_context_chunk(struct
virtiovf_migration_file *migf,
         */
        for_each_sg(buf->table.sgt.sgl, sg, nent - 1, i)
                ;
+       last_sg = sg;

        if (!sg_is_last(sg)) {
                unmark_end = true;
                sg_mark_end(sg);
        }

+       for_each_sg(buf->table.sgt.sgl, sg, nent, i)
+               capacity += sg->length;
+
        ret = virtio_pci_admin_dev_parts_get(migf->virtvdev->core_device.pdev,
                                             VIRTIO_RESOURCE_OBJ_DEV_PARTS,
                                             migf->obj_id,

VIRTIO_ADMIN_CMD_DEV_PARTS_GET_TYPE_ALL,
                                             buf->table.sgt.sgl, &res_size);
+
        /* Restore the original SG mark end */
        if (unmark_end)
-               sg_unmark_end(sg);
+               sg_unmark_end(last_sg);
        if (ret)
                goto out;
+       if (res_size > capacity) {
+               ret = -EIO;
+               goto out;
+       }

        buf->length = res_size;
        header_buf = virtiovf_get_data_buffer(migf,
--
2.43.0
